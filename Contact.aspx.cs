
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Web;
using System.Web.UI;

namespace Advocate24
{
    public partial class Contact : Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["S24"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void cvConsent_ServerValidate(
            object source,
            System.Web.UI.WebControls.ServerValidateEventArgs args)
        {
            args.IsValid = chkConsent.Checked;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            Page.Validate("Contact");

            if (!Page.IsValid)
                return;

            // Honeypot spam protection
            if (!string.IsNullOrWhiteSpace(txtWebsite.Text))
                return;

            string name = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();

            string company = txtCompany.Text.Trim();
            string service = ddlEnquiryType.SelectedValue;
            string budget = ddlBudget.SelectedValue;

            string subject = txtSubject.Text.Trim();
            string description = txtMessage.Text.Trim();

            if (name.Length > 150 ||
                email.Length > 150 ||
                phone.Length > 20 ||
                company.Length > 200 ||
                service.Length > 100 ||
                budget.Length > 100 ||
                subject.Length > 200 ||
                description.Length > 5000)
            {
                ShowMessage(
                    "Please check the length of the information entered.",
                    false);
                return;
            }

            try
            {
                MailAddress validatedEmail = new MailAddress(email);

                if (!string.Equals(
                    validatedEmail.Address,
                    email,
                    StringComparison.OrdinalIgnoreCase))
                {
                    ShowMessage("Please enter a valid email address.", false);
                    return;
                }

                // Save enquiry in database
                long enquiryId = SaveEnquiry(
                    name,
                    email,
                    phone,
                    company,
                    service,
                    budget,
                    subject,
                    description
                );

                // Send notification to admin
                bool adminEmailSent = SendAdminNotification(
                    enquiryId,
                    name,
                    email,
                    phone,
                    company,
                    service,
                    budget,
                    subject,
                    description
                );

                // Send acknowledgement to visitor
                bool customerEmailSent =
                    SendCustomerAcknowledgement(name, email, enquiryId);

                if (adminEmailSent)
                {
                    ShowMessage(
                        "Thank you! Your enquiry has been submitted successfully. " +
                        "Your reference number is AX-" + enquiryId +
                        ". We will contact you soon.",
                        true);
                }
                else
                {
                    ShowMessage(
                        "Your enquiry has been saved successfully with reference AX-" +
                        enquiryId +
                        ". However, the notification email could not be sent. " +
                        "Our team can still access your enquiry.",
                        true);
                }

                ClearForm();
            }
            catch (FormatException)
            {
                ShowMessage("Please enter a valid email address.", false);
            }
            catch (SqlException)
            {
                ShowMessage(
                    "We could not save your enquiry right now. Please try again later.",
                    false);
            }
            catch (Exception)
            {
                ShowMessage(
                    "Something went wrong while processing your enquiry. Please try again later.",
                    false);
            }
        }

        // SAVE ENQUIRY
        private long SaveEnquiry(
            string name,
            string email,
            string phone,
            string company,
            string service,
            string budget,
            string subject,
            string description)
        {
            string query = @"
                INSERT INTO ContactEnquiries
                (
                    FullName,
                    Email,
                    Phone,
                    Company,
                    Service,
                    Budget,
                    Subject,
                    Description,
                    CreatedDate,
                    Status,
                    SiteName,
                    IsActive
                )
                VALUES
                (
                    @FullName,
                    @Email,
                    @Phone,
                    @Company,
                    @Service,
                    @Budget,
                    @Subject,
                    @Description,
                    GETDATE(),
                    'New',
                    'Advocatex24',
                    1
                );

                SELECT CAST(SCOPE_IDENTITY() AS BIGINT);";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add(
                    "@FullName", SqlDbType.NVarChar, 150).Value = name;

                cmd.Parameters.Add(
                    "@Email", SqlDbType.NVarChar, 150).Value = email;

                cmd.Parameters.Add(
                    "@Phone", SqlDbType.NVarChar, 20).Value = phone;

                cmd.Parameters.Add(
                    "@Company", SqlDbType.NVarChar, 200).Value =
                    string.IsNullOrWhiteSpace(company)
                        ? (object)DBNull.Value
                        : company;

                cmd.Parameters.Add(
                    "@Service", SqlDbType.NVarChar, 100).Value = service;

                cmd.Parameters.Add(
                    "@Budget", SqlDbType.NVarChar, 100).Value =
                    string.IsNullOrWhiteSpace(budget)
                        ? (object)DBNull.Value
                        : budget;

                cmd.Parameters.Add(
                    "@Subject", SqlDbType.NVarChar, 200).Value =
                    string.IsNullOrWhiteSpace(subject)
                        ? (object)DBNull.Value
                        : subject;

                cmd.Parameters.Add(
                    "@Description", SqlDbType.NVarChar, -1).Value = description;

                con.Open();

                return Convert.ToInt64(cmd.ExecuteScalar());
            }
        }

        // ADMIN EMAIL
        private bool SendAdminNotification(
            long enquiryId,
            string name,
            string email,
            string phone,
            string company,
            string service,
            string budget,
            string subject,
            string description)
        {
            string adminEmail =
                ConfigurationManager.AppSettings["ContactToEmail"];

            if (string.IsNullOrWhiteSpace(adminEmail))
                return false;

            string body = @"
                <div style='font-family:Arial;color:#10233f;'>
                    <h2>New Contact Enquiry - AdvocateX24</h2>

                    <p>A new enquiry has been submitted through your website.</p>

                    <table cellpadding='9' cellspacing='0' border='1'
                        style='border-collapse:collapse;width:100%;'>

                        <tr>
                            <td><b>Enquiry ID</b></td>
                            <td>AX-" + enquiryId + @"</td>
                        </tr>

                        <tr>
                            <td><b>Name</b></td>
                            <td>" + HttpUtility.HtmlEncode(name) + @"</td>
                        </tr>

                        <tr>
                            <td><b>Email</b></td>
                            <td>" + HttpUtility.HtmlEncode(email) + @"</td>
                        </tr>

                        <tr>
                            <td><b>Phone</b></td>
                            <td>" + HttpUtility.HtmlEncode(phone) + @"</td>
                        </tr>

                        <tr>
                            <td><b>Company</b></td>
                            <td>" + HttpUtility.HtmlEncode(company) + @"</td>
                        </tr>

                        <tr>
                            <td><b>Service</b></td>
                            <td>" + HttpUtility.HtmlEncode(service) + @"</td>
                        </tr>

                        <tr>
                            <td><b>Budget</b></td>
                            <td>" + HttpUtility.HtmlEncode(budget) + @"</td>
                        </tr>

                        <tr>
                            <td><b>Subject</b></td>
                            <td>" + HttpUtility.HtmlEncode(subject) + @"</td>
                        </tr>

                        <tr>
                            <td><b>Description</b></td>
                            <td>" +
                            HttpUtility.HtmlEncode(description)
                                .Replace("\r\n", "<br />")
                                .Replace("\n", "<br />") +
                            @"</td>
                        </tr>

                    </table>

                    <p>Please review this enquiry in your administration panel.</p>
                </div>";

            return SendEmail(
                adminEmail,
                "New Contact Enquiry - AdvocateX24 (AX-" + enquiryId + ")",
                body
            );
        }

        // CUSTOMER ACKNOWLEDGEMENT EMAIL
        private bool SendCustomerAcknowledgement(
            string name,
            string email,
            long enquiryId)
        {
            string body = @"
                <div style='font-family:Arial;color:#10233f;line-height:1.7;'>
                    <h2>Thank You for Contacting AdvocateX24</h2>

                    <p>Dear " + HttpUtility.HtmlEncode(name) + @",</p>

                    <p>
                        Thank you for reaching out to AdvocateX24.
                        We have successfully received your enquiry.
                    </p>

                    <p>
                        Your enquiry reference number is:
                        <strong>AX-" + enquiryId + @"</strong>
                    </p>

                    <p>
                        Our team will review the information you submitted
                        and contact you using the details provided.
                    </p>

                    <p>
                        Regards,<br />
                        <strong>Team AdvocateX24</strong>
                    </p>
                </div>";

            return SendEmail(
                email,
                "Enquiry Received - AdvocateX24",
                body
            );
        }

        // COMMON EMAIL METHOD
        private bool SendEmail(
            string toEmail,
            string subject,
            string body)
        {
            try
            {
                string host =
                    ConfigurationManager.AppSettings["SmtpHost"];

                string portValue =
                    ConfigurationManager.AppSettings["SmtpPort"];

                string smtpUser =
                    ConfigurationManager.AppSettings["SmtpUser"];

                string smtpPassword =
                    ConfigurationManager.AppSettings["SmtpPassword"];

                string fromEmail =
                    ConfigurationManager.AppSettings["SmtpFromEmail"];

                string sslValue =
                    ConfigurationManager.AppSettings["SmtpEnableSsl"];

                if (string.IsNullOrWhiteSpace(host) ||
                    string.IsNullOrWhiteSpace(smtpUser) ||
                    string.IsNullOrWhiteSpace(smtpPassword) ||
                    string.IsNullOrWhiteSpace(fromEmail))
                {
                    return false;
                }

                int port = Convert.ToInt32(portValue);
                bool enableSsl = Convert.ToBoolean(sslValue);

                using (MailMessage mail = new MailMessage())
                {
                    mail.From = new MailAddress(fromEmail, "AdvocateX24");
                    mail.To.Add(new MailAddress(toEmail));
                    mail.Subject = subject;
                    mail.Body = body;
                    mail.IsBodyHtml = true;

                    using (SmtpClient smtp = new SmtpClient(host, port))
                    {
                        smtp.Credentials =
                            new NetworkCredential(smtpUser, smtpPassword);

                        smtp.EnableSsl = enableSsl;
                        smtp.DeliveryMethod =
                            SmtpDeliveryMethod.Network;

                        smtp.Timeout = 20000;

                        smtp.Send(mail);
                    }
                }

                return true;
            }
            catch (Exception)
            {
                // Add secure server-side logging here.
                return false;
            }
        }

        // DISPLAY MESSAGE
        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = HttpUtility.HtmlEncode(message);

            lblMessage.ForeColor = success
                ? System.Drawing.Color.Green
                : System.Drawing.Color.Red;
        }

        // CLEAR FORM
        private void ClearForm()
        {
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtCompany.Text = "";
            txtSubject.Text = "";
            txtMessage.Text = "";

            ddlEnquiryType.SelectedIndex = 0;
            ddlBudget.SelectedIndex = 0;

            chkConsent.Checked = false;
        }
    }
}
