using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Advocate24
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    string city = "";
                    string area = "";

                    string widget = Convert.ToString(
                        Page.RouteData.Values["WidgetType"]
                    ).Trim();

                    // ==========================================
                    // CASE 1: HOMEPAGE
                    // ==========================================
                    // Example:
                    // https://site.com/
                    //
                    // Homepage par default City + Default Area
                    // ==========================================
                    if (string.IsNullOrEmpty(widget))
                    {
                        Session["City"] =
                            ConfigurationManager.AppSettings["DefaultCity"];

                        Session["Area"] =
                            ConfigurationManager.AppSettings["DefaultArea"];

                        Utility._GetMainContentText(
                            "33",
                            _LiteralContent,
                            null,
                            null
                        );

                        return;
                    }

                    // ==========================================
                    // CASE 2: GET CITY FROM URL
                    // ==========================================
                    if (Request.Url.Segments.Length > 1)
                    {
                        string cityFromUrl =
                            Request.Url.Segments[1]
                            .Replace("/", "")
                            .Trim();

                        city = Utility._GetCityNameCamlecase(cityFromUrl);
                    }

                    // ==========================================
                    // CASE 3: GET AREA FROM WIDGET URL
                    // ==========================================
                    //
                    // Example:
                    // Practice-Area-in-Agra-Achnera
                    //
                    // afterIn = Agra-Achnera
                    // citySlug = agra
                    // remaining = -Achnera
                    // area = Achnera
                    // ==========================================
                    if (widget.Contains("-in-") &&
                        !string.IsNullOrEmpty(city))
                    {
                        string afterIn = widget.Split(
                            new string[] { "-in-" },
                            StringSplitOptions.None
                        )[1];

                        string citySlug =
                            Utility.GenerateSlug(city);

                        if (afterIn.StartsWith(
                            citySlug,
                            StringComparison.OrdinalIgnoreCase))
                        {
                            string remaining =
                                afterIn.Substring(citySlug.Length);

                            if (remaining.StartsWith("-"))
                            {
                                area = remaining
                                    .Substring(1)
                                    .Replace("-", " ")
                                    .Trim();
                            }
                        }
                    }

                    // ==========================================
                    // SESSION UPDATE
                    // ==========================================
                    //
                    // City URL:
                    // /Agra/Practice-Area-in-Agra
                    //
                    // => City = Agra
                    // => Area = ""
                    //
                    // Area URL:
                    // /Agra/Practice-Area-in-Agra-Achnera
                    //
                    // => City = Agra
                    // => Area = Achnera
                    // ==========================================

                    if (!string.IsNullOrEmpty(city))
                    {
                        Session["City"] = city;
                    }
                    else
                    {
                        Session["City"] =
                            ConfigurationManager.AppSettings["DefaultCity"];
                    }

                    // IMPORTANT:
                    // widget present hai to area URL se decide hoga.
                    // Agar URL me area nahi hai to area empty rahega.
                    Session["Area"] = area;

                    // ==========================================
                    // LOAD PAGE CONTENT
                    // ==========================================
                    Utility._SetPageContents(
                        _LiteralContent,
                        null,
                        null
                    );
                }
                catch (Exception ex)
                {
                    _LiteralContent.Text =
                        "<h3>Error</h3><br/>" +
                        HttpUtility.HtmlEncode(ex.ToString());
                }
            }
        }
    }
}