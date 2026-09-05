using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Advocate24
{
    public class Utility
    {
        static public System.Data.DataTable _GetDataTable24(String _Query)
        {
            SqlDataAdapter adapter = new SqlDataAdapter(_Query, ConfigurationManager.ConnectionStrings["S24"].ConnectionString);
            System.Data.DataTable dt = new System.Data.DataTable();
            adapter.Fill(dt);
            return dt;
        }


        public static DataTable _GetLocation()
        {
            Page page = HttpContext.Current.Handler as Page;
            DataTable _DataTable = new DataTable();//IsActive=1 AND
            SqlDataAdapter _DataAdapter;
            _DataAdapter = new SqlDataAdapter("SELECT city_name FROM cities", ConfigurationManager.ConnectionStrings["S24"].ConnectionString);
            _DataAdapter.Fill(_DataTable);
            return _DataTable;
        }
        public static string _GetFormatedURL(String _Val)
        {
            return _Val.Replace(" ", "-");
        }
        public static String _GetMainContentText(String _PageId, Literal _Literal, Literal _LiteralHeader, DataList _DataList)
        {

            StringBuilder _ContentText = new StringBuilder();

            DataTable _DataTable = _GetDataTable24("select * from SiteContent where ID=" + _PageId);
            if (_DataTable != null && _DataTable.Rows.Count > 0)
            {
                Page page = HttpContext.Current.Handler as Page;
                page.Title = Convert.ToString(_DataTable.Rows[0]["PageTitle"])
                 .Replace("_#City#_", Convert.ToString(HttpContext.Current.Session["City"]))
                 .Replace("_#Area#_", Convert.ToString(HttpContext.Current.Session["Area"])).Replace("_#Lawyer#_", Convert.ToString(ConfigurationManager.AppSettings["Legalword"])).Replace("_#Lawyers#_", Convert.ToString(ConfigurationManager.AppSettings["Legalwords"])).Replace("_#SName#_", Convert.ToString(ConfigurationManager.AppSettings["SName"]));
                if (Convert.ToString(ConfigurationManager.AppSettings["SityOnly"]).Equals("0") && ConfigurationManager.AppSettings["Cities"].Contains(Convert.ToString(HttpContext.Current.Session["City"]).ToLower()))
                    page.Title = Convert.ToString(HttpContext.Current.Session["City"]) + " | " +
                    Convert.ToString(_DataTable.Rows[0]["PAGETITLE"])
                    .Replace("_#City#_", Convert.ToString(HttpContext.Current.Session["City"]))
                    .Replace("_#Area#_", Convert.ToString(HttpContext.Current.Session["Area"])).Replace("_#Lawyer#_", Convert.ToString(ConfigurationManager.AppSettings["Legalword"])).Replace("_#Lawyers#_", Convert.ToString(ConfigurationManager.AppSettings["Legalwords"])).Replace("_#SName#_", Convert.ToString(ConfigurationManager.AppSettings["SName"]));
                //Add Keywords Meta Tag
                HtmlMeta keywords = new HtmlMeta();
                keywords.HttpEquiv = "keywords";
                keywords.Name = "keywords";
                keywords.Content = Convert.ToString(_DataTable.Rows[0]["metakey"])
                    .Replace("_#City#_", Convert.ToString(HttpContext.Current.Session["City"]))
                    .Replace("_#Area#_", Convert.ToString(HttpContext.Current.Session["Area"])).Replace("_#Lawyer#_", Convert.ToString(ConfigurationManager.AppSettings["Legalword"])).Replace("_#Lawyers#_", Convert.ToString(ConfigurationManager.AppSettings["Legalwords"])).Replace("_#SName#_", Convert.ToString(ConfigurationManager.AppSettings["SName"]));
                page.Header.Controls.Add(keywords);

                //Add Description Meta Tag
                HtmlMeta description = new HtmlMeta();
                description.HttpEquiv = "description";
                description.Name = "description";
                description.Content =
                Convert.ToString(_DataTable.Rows[0]["Description"])
                .Replace("_#City#_", Convert.ToString(HttpContext.Current.Session["City"]))
                .Replace("_#Area#_", Convert.ToString(HttpContext.Current.Session["Area"])).Replace("_#Lawyer#_", Convert.ToString(ConfigurationManager.AppSettings["Legalword"])).Replace("_#Lawyers#_", Convert.ToString(ConfigurationManager.AppSettings["Legalwords"])).Replace("_#SName#_", Convert.ToString(ConfigurationManager.AppSettings["SName"]));
                if (Convert.ToString(ConfigurationManager.AppSettings["SityOnly"]).Equals("0") && ConfigurationManager.AppSettings["Cities"].Contains(Convert.ToString(HttpContext.Current.Session["City"]).ToLower()))
                    description.Content = Convert.ToString(HttpContext.Current.Session["City"]) + " | " +
                    Convert.ToString(_DataTable.Rows[0]["Description"])
                    .Replace("_#City#_", Convert.ToString(HttpContext.Current.Session["City"]))
                    .Replace("_#Area#_", Convert.ToString(HttpContext.Current.Session["Area"])).Replace("_#Lawyer#_", Convert.ToString(ConfigurationManager.AppSettings["Legalword"])).Replace("_#Lawyers#_", Convert.ToString(ConfigurationManager.AppSettings["Legalwords"])).Replace("_#SName#_", Convert.ToString(ConfigurationManager.AppSettings["SName"]));
                page.Header.Controls.Add(description);
                if (_LiteralHeader != null)
                    _LiteralHeader.Text =
                    Convert.ToString(_DataTable.Rows[0]["PageHeader"])
                    .Replace("_#City#_", Convert.ToString(HttpContext.Current.Session["City"]))
                    .Replace("_#Area#_", Convert.ToString(HttpContext.Current.Session["Area"])).Replace("_#Lawyer#_", Convert.ToString(ConfigurationManager.AppSettings["Legalword"])).Replace("_#Lawyers#_", Convert.ToString(ConfigurationManager.AppSettings["Legalwords"])).Replace("_#SName#_", Convert.ToString(ConfigurationManager.AppSettings["SName"]));

                _Literal.Text = HttpUtility.HtmlDecode(
                    Convert.ToString(_DataTable.Rows[0]["PageContent"])
                    .Replace("%23", "#")
                    .Replace("_#City#_", Convert.ToString(HttpContext.Current.Session["City"]))
                    .Replace("_#Area#_", Convert.ToString(HttpContext.Current.Session["Area"]))
                    .Replace("_#Lawyer#_", Convert.ToString(ConfigurationManager.AppSettings["Legalword"]))
                    .Replace("_#Lawyers#_", Convert.ToString(ConfigurationManager.AppSettings["Legalwords"]))
                    .Replace("_#SName#_", Convert.ToString(ConfigurationManager.AppSettings["SName"]))
                    .Replace("_#SiteURL#_", Convert.ToString(ConfigurationManager.AppSettings["HostURL"]))
                );
            }


            return _ContentText.ToString();
        }


        public static string _SetPageContents(
      Literal _PageContent,
      Literal _PageHeader,
      DataList _DataList)
        {
            string _LinkTitle = "Legal Services";

            try
            {
                Page page = HttpContext.Current.Handler as Page;

                if (page == null)
                    return _LinkTitle.ToUpper();

                string widget = Convert.ToString(
                    page.RouteData.Values["WidgetType"]
                ).Trim();

                if (string.IsNullOrEmpty(widget))
                    return _LinkTitle.ToUpper();

                // ==========================================
                // SESSION VALUES
                // ==========================================
                string city = Convert.ToString(
                    HttpContext.Current.Session["City"]
                ).Trim();

                string area = Convert.ToString(
                    HttpContext.Current.Session["Area"]
                ).Trim();

                string lawyer = Convert.ToString(
                    ConfigurationManager.AppSettings["Legalword"]
                ).Trim();

                string lawyers = Convert.ToString(
                    ConfigurationManager.AppSettings["Legalwords"]
                ).Trim();

                string siteName = Convert.ToString(
                    ConfigurationManager.AppSettings["SName"]
                ).Trim();


                // ==========================================
                // CITY SLUG
                // ==========================================
                string citySlug = GenerateSlug(city);

                // ==========================================
                // AREA SLUG
                // ==========================================
                string areaSlug = GenerateSlug(area);

                // ==========================================
                // ORIGINAL WIDGET
                // ==========================================
                string serviceSlug = widget;


                // ==========================================
                // REMOVE AREA FROM END OF WIDGET
                //
                // Example:
                //
                // Practice-Area-in-Agra-Achnera
                //
                // becomes:
                //
                // Practice-Area-in-Agra
                // ==========================================
                if (!string.IsNullOrEmpty(areaSlug))
                {
                    string areaSuffix = "-" + areaSlug;

                    if (serviceSlug.EndsWith(
                        areaSuffix,
                        StringComparison.OrdinalIgnoreCase))
                    {
                        serviceSlug = serviceSlug.Substring(
                            0,
                            serviceSlug.Length - areaSuffix.Length
                        );
                    }
                }


                // ==========================================
                // REMOVE CITY FROM END
                //
                // Example:
                //
                // Practice-Area-in-Agra
                //
                // becomes:
                //
                // Practice-Area
                // ==========================================
                string citySuffix = "-in-" + citySlug;

                if (!string.IsNullOrEmpty(citySlug) &&
                    serviceSlug.EndsWith(
                        citySuffix,
                        StringComparison.OrdinalIgnoreCase))
                {
                    serviceSlug = serviceSlug.Substring(
                        0,
                        serviceSlug.Length - citySuffix.Length
                    );
                }


                // ==========================================
                // SERVICE NAME
                // ==========================================
                string serviceName =
                    serviceSlug
                    .Replace("-", " ")
                    .Trim();


                // ==========================================
                // DEBUG - REMOVE AFTER TESTING
                // ==========================================
                /*
                throw new Exception(
                    "Widget = " + widget +
                    "<br/>City = " + city +
                    "<br/>Area = " + area +
                    "<br/>CitySlug = " + citySlug +
                    "<br/>AreaSlug = " + areaSlug +
                    "<br/>ServiceSlug = " + serviceSlug +
                    "<br/>ServiceName = " + serviceName
                );
                */


                // ==========================================
                // DETERMINE SITE CONTENT TITLE
                // ==========================================
                string Val = "";


                // ==========================================
                // ABOUT PAGE
                // ==========================================
                if (serviceName.Equals(
                    "about " + siteName,
                    StringComparison.OrdinalIgnoreCase))
                {
                    Val =
                        "About _#SName#_ in _#City#_";
                }


                // ==========================================
                // ABOUT PAGE - WITHOUT SPACE
                // ==========================================
                else if (serviceName.Equals(
                    "about" + siteName,
                    StringComparison.OrdinalIgnoreCase))
                {
                    Val =
                        "About _#SName#_ in _#City#_";
                }


                // ==========================================
                // CONTACT PAGE
                // ==========================================
                else if (serviceName.Equals(
                    "contact us",
                    StringComparison.OrdinalIgnoreCase))
                {
                    Val =
                        "Contact Us in _#City#_";
                }


                // ==========================================
                // PRACTICE AREA
                // ==========================================
                else if (serviceName.Equals(
                    "practice area",
                    StringComparison.OrdinalIgnoreCase))
                {
                    Val =
                        "Practice Area in _#City#_";
                }


                // ==========================================
                // NORMAL SERVICE
                // ==========================================
                else
                {
                    Val = serviceName + " in _#City#_";

                    // ==========================================
                    // CONVERT LEGAL WORD TO CMS TOKEN
                    // ==========================================
                    //
                    // Advocate24 URL:
                    // Criminal-Advocate
                    //
                    // OR old URL:
                    // Criminal-Lawyer
                    //
                    // Both should search:
                    // Criminal _#Lawyer#_ in _#City#_
                    // ==========================================

                    if (!string.IsNullOrEmpty(lawyer))
                    {
                        Val = Regex.Replace(
                            Val,
                            @"\b(Lawyer|Advocate)\b",
                            "_#Lawyer#_",
                            RegexOptions.IgnoreCase
                        );
                    }
                }


                // ==========================================
                // DATABASE CONTENT
                // ==========================================
                DataTable _DataTable = _GetDataTable24(
                    "SELECT * FROM SiteContent " +
                    "WHERE Title='" +
                    Val.Replace("'", "''") +
                    "'"
                );


                // ==========================================
                // CONTENT FOUND
                // ==========================================
                if (_DataTable != null &&
                    _DataTable.Rows.Count > 0)
                {
                    DataRow row = _DataTable.Rows[0];


                    // ==========================================
                    // PAGE TITLE
                    // ==========================================
                    page.Title =
                        Convert.ToString(row["PageTitle"])
                        .Replace(
                            "_#City#_",
                            city)
                        .Replace(
                            "_#Area#_",
                            area)
                        .Replace(
                            "_#Lawyer#_",
                            lawyer)
                        .Replace(
                            "_#Lawyers#_",
                            lawyers)
                        .Replace(
                            "_#SName#_",
                            siteName);


                    // ==========================================
                    // KEYWORDS
                    // ==========================================
                    HtmlMeta keywords =
                        new HtmlMeta();

                    keywords.Name = "keywords";

                    keywords.Content =
                        Convert.ToString(row["MetaKey"])
                        .Replace(
                            "_#City#_",
                            city)
                        .Replace(
                            "_#Area#_",
                            area)
                        .Replace(
                            "_#Lawyer#_",
                            lawyer)
                        .Replace(
                            "_#Lawyers#_",
                            lawyers)
                        .Replace(
                            "_#SName#_",
                            siteName);

                    page.Header.Controls.Add(
                        keywords
                    );


                    // ==========================================
                    // DESCRIPTION
                    // ==========================================
                    HtmlMeta description =
                        new HtmlMeta();

                    description.Name = "description";

                    description.Content =
                        Convert.ToString(row["Description"])
                        .Replace(
                            "_#City#_",
                            city)
                        .Replace(
                            "_#Area#_",
                            area)
                        .Replace(
                            "_#Lawyer#_",
                            lawyer)
                        .Replace(
                            "_#Lawyers#_",
                            lawyers)
                        .Replace(
                            "_#SName#_",
                            siteName);

                    page.Header.Controls.Add(
                        description
                    );


                    // ==========================================
                    // PAGE HEADER
                    // ==========================================
                    if (_PageHeader != null)
                    {
                        _PageHeader.Text =
                            Convert.ToString(
                                row["PageHeader"]
                            )
                            .Replace(
                                "_#City#_",
                                city)
                            .Replace(
                                "_#Area#_",
                                area)
                            .Replace(
                                "_#Lawyer#_",
                                lawyer)
                            .Replace(
                                "_#Lawyers#_",
                                lawyers)
                            .Replace(
                                "_#SName#_",
                                siteName);
                    }


                    // ==========================================
                    // PAGE CONTENT
                    // ==========================================
                    if (_PageContent != null)
                    {
                        _PageContent.Text =
                            HttpUtility.HtmlDecode(
                                Convert.ToString(
                                    row["PageContent"]
                                )
                                .Replace(
                                    "_#City#_",
                                    city)
                                .Replace(
                                    "_#Area#_",
                                    area)
                                .Replace(
                                    "_#Lawyer#_",
                                    lawyer)
                                .Replace(
                                    "_#Lawyers#_",
                                    lawyers)
                                .Replace(
                                    "_#SName#_",
                                    siteName)
                            );
                    }


                    // ==========================================
                    // LINK TITLE
                    // ==========================================
                    string linkTitle =
                        Convert.ToString(
                            row["LinkTitle"]
                        ).Trim();

                    if (!string.IsNullOrEmpty(linkTitle))
                    {
                        _LinkTitle = linkTitle;
                    }
                }
                else
                {
                    // ==========================================
                    // CONTENT NOT FOUND
                    // ==========================================
                    /*
                    throw new Exception(
                        "CONTENT NOT FOUND" +
                        "<br/>Widget = " + widget +
                        "<br/>City = " + city +
                        "<br/>Area = " + area +
                        "<br/>ServiceName = " + serviceName +
                        "<br/>DB Title Searched = " + Val
                    );
                    */
                }
            }
            catch (Exception ex)
            {
                // Debug ke liye temporarily uncomment kar sakte ho
                /*
                throw new Exception(
                    "SetPageContents Error: " +
                    ex.ToString()
                );
                */

                string error = ex.Message;
            }

            return _LinkTitle.ToUpper();
        }

        public static void _SetLocationsHome(
            Literal _LiteralColl1,
            Literal _LiteralColl2,
            String _Page,
            String _PageName)
        {
            string host =
                ConfigurationManager.AppSettings["HostURL"];

            StringBuilder sb = new StringBuilder();

            // ==========================================
            // CURRENT CITY
            // ==========================================
            string currentCity = Convert.ToString(
                HttpContext.Current.Session["City"]
            ).Trim();

            if (string.IsNullOrEmpty(currentCity))
            {
                currentCity =
                    ConfigurationManager.AppSettings["DefaultCity"];

                if (string.IsNullOrEmpty(currentCity))
                    currentCity = "Delhi";
            }

            // ==========================================
            // FIND CITY
            // ==========================================
            DataTable cityDt = _GetDataTable24(
                "SELECT id, city_name FROM cities " +
                "WHERE city_name='" +
                currentCity.Replace("'", "''") +
                "' AND Active=1"
            );

            if (cityDt == null || cityDt.Rows.Count == 0)
            {
                _LiteralColl1.Text = "";
                return;
            }

            string cityId =
                Convert.ToString(cityDt.Rows[0]["id"]);

            string cityName =
                Convert.ToString(cityDt.Rows[0]["city_name"]).Trim();

            // IMPORTANT:
            // GenerateSlug() nahi
            // GenerateUrlSegment() use karna hai
            string citySlug =
                GenerateUrlSegment(cityName);

            // ==========================================
            // GET SERVICE
            // ==========================================
            string service =
                Convert.ToString(_Page).Trim();

            if (string.IsNullOrEmpty(service))
                service = "Criminal Advocate";

            // ==========================================
            // REPLACE TOKENS
            // ==========================================
            service = service
                .Replace("_#City#_", "")
                .Replace("_#Area#_", "")
                .Replace(
                    "_#Lawyer#_",
                    ConfigurationManager.AppSettings["Legalword"])
                .Replace(
                    "_#Lawyers#_",
                    ConfigurationManager.AppSettings["Legalwords"])
                .Replace(
                    "_#SName#_",
                    ConfigurationManager.AppSettings["SName"]);

            // ==========================================
            // REMOVE CITY PART FROM SERVICE
            // ==========================================
            string cityText = cityName;

            service = Regex.Replace(
                service,
                @"-in-" + Regex.Escape(cityText) + "$",
                "",
                RegexOptions.IgnoreCase
            );

            service = Regex.Replace(
                service,
                @"\s+in\s+" + Regex.Escape(cityText) + "$",
                "",
                RegexOptions.IgnoreCase
            );

            // ==========================================
            // SERVICE SLUG
            // ==========================================
            //
            // Matching ke liye lowercase slug okay hai.
            // URL generate karte time hum GenerateUrlSegment()
            // use karenge.
            //
            service = GenerateUrlSegment(service);

            // ==========================================
            // GET AREAS
            // ==========================================
            DataTable areaDt = _GetDataTable24(
                "SELECT area_name FROM areas " +
                "WHERE city_id=" + cityId +
                " ORDER BY area_name"
            );

            if (areaDt != null && areaDt.Rows.Count > 0)
            {
                foreach (DataRow areaRow in areaDt.Rows)
                {
                    string area =
                        Convert.ToString(
                            areaRow["area_name"]
                        ).Trim();

                    if (string.IsNullOrEmpty(area))
                        continue;

                    // IMPORTANT:
                    // GenerateSlug() nahi
                    // GenerateUrlSegment() use hoga
                    string areaSlug =
                        GenerateUrlSegment(area);

                    // ==========================================
                    // FINAL SERVICE SLUG
                    // ==========================================
                    string finalSlug =
                        service +
                        "-in-" +
                        citySlug +
                        "-" +
                        areaSlug;

                    // ==========================================
                    // FINAL URL
                    // ==========================================
                    string url =
                        host.TrimEnd('/') +
                        "/" +
                        citySlug +
                        "/" +
                        finalSlug;

                    sb.Append(
                        "<a href='" +
                        HttpUtility.HtmlAttributeEncode(url) +
                        "' " +
                        "class='inline-block bg-gray-100 " +
                        "hover:bg-orange-500 hover:text-white " +
                        "px-3 py-1 rounded-full text-xs " +
                        "whitespace-nowrap transition mr-2 mb-2'>"
                    );

                    sb.Append(
                        HttpUtility.HtmlEncode(area)
                    );

                    sb.Append("</a>");
                }
            }

            _LiteralColl1.Text = sb.ToString();
        }

        public static void _SetCities(Literal litCities)
        {
            string host = ConfigurationManager.AppSettings["HostURL"].TrimEnd('/');

            StringBuilder sb = new StringBuilder();

            string service = "";

            Page page = HttpContext.Current.Handler as Page;

            if (!String.IsNullOrEmpty(Convert.ToString(page.RouteData.Values["WidgetType"])))
            {
                service = Convert.ToString(page.RouteData.Values["WidgetType"]);

                if (service.Contains("-in-"))
                    service = service.Split(new string[] { "-in-" }, StringSplitOptions.None)[0];
                service = service
                .Replace("_#City#_", "")
                .Replace("_#Area#_", "")
                .Replace("_#Lawyer#_", ConfigurationManager.AppSettings["Legalword"])
                .Replace("_#Lawyers#_", ConfigurationManager.AppSettings["Legalwords"])
                .Replace("_#SName#_", ConfigurationManager.AppSettings["SName"]);
            }
            else
            {
                service = "Criminal-Advocate";
            }

            DataTable dt = _GetDataTable24(
                "SELECT city_name FROM cities WHERE Active=1 ORDER BY city_name");

            foreach (DataRow dr in dt.Rows)
            {
                string city = dr["city_name"].ToString();

                string citySlug = GenerateUrlSegment(city);
                string url = host + "/" +
                             citySlug + "/" +
                             service + "-in-" + citySlug;

                sb.Append("<a href='" + url + "' class='inline-block bg-light px-3 py-1 rounded-full text-xs mr-2 mb-2'>");
                sb.Append(city);
                sb.Append("</a>");
            }

            litCities.Text = sb.ToString();
        }

        public static String _GetCityNameCamlecase(String _Val)
        {
            return _Val.Substring(0, 1).ToUpper() + _Val.Substring(1, _Val.Length - 1);
        }
        public static string GenerateSlug(string phrase)
        {
            if (string.IsNullOrEmpty(phrase)) return "";
            string str = phrase.ToLower();
            str = Regex.Replace(str, @"[^a-z0-9\s-]", "");
            str = Regex.Replace(str, @"\s+", " ").Trim();
            str = str.Replace(" ", "-");
            str = Regex.Replace(str, @"-+", "-");
            return str;
        }

        public static string GenerateUrlSegment(string value)
{
    if (string.IsNullOrWhiteSpace(value))
        return "";

    value = value.Trim();

    // Special characters remove
    value = System.Text.RegularExpressions.Regex.Replace(
        value,
        @"[^a-zA-Z0-9\s-]",
        ""
    );

    // Multiple spaces -> single space
    value = System.Text.RegularExpressions.Regex.Replace(
        value,
        @"\s+",
        " "
    ).Trim();

    // Space -> hyphen
    value = value.Replace(" ", "-");

    // Multiple hyphens -> single hyphen
    value = System.Text.RegularExpressions.Regex.Replace(
        value,
        @"-+",
        "-"
    );

    return value;
}

    }
}