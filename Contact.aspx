<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Advocate24.Contact" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta name="description" content="Contact AdvocateX24 for legal information, advocate enquiries and assistance across India. Share your legal query with our team and take the next step towards understanding your options." />
    <meta name="keywords" content="Contact AdvocateX24, Legal Services India, Legal Help India, Advocate Consultation, Find a Lawyer, Online Legal Enquiry, Legal Advice India" />
    <meta name="robots" content="index, follow" />

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="ax24-contact-page">

    <!-- HERO -->
    <section class="ax24-contact-hero">
        <div class="ax24-contact-container">
            <div class="ax24-contact-breadcrumb">
                <a href="Default.aspx">Home</a> / Contact Us
            </div>
            <h1>Let's Talk About Your Legal Needs</h1>
            <p>
                Sometimes, the hardest part of dealing with a legal issue is knowing
                where to begin. Whether you need information about a legal matter,
                want to explore your options or simply have a question about our
                services, AdvocateX24 is here to help you take that first step.
            </p>
        </div>
    </section>

    <!-- INTRODUCTION -->
    <section class="ax24-contact-intro">
        <div class="ax24-contact-container">
            <div class="ax24-contact-intro-grid">
                <div>
                    <span class="ax24-contact-eyebrow">We Are Listening</span>
                    <h2>Every Legal Concern Deserves To Be Heard</h2>
                    <p>
                        Legal problems do not always arrive with a warning. A property
                        disagreement, a family concern, a business decision or an
                        unexpected legal notice can leave anyone feeling uncertain
                        about what to do next. In such moments, clear information and
                        the right direction can make a real difference.
                    </p>
                    <p>
                        At AdvocateX24, we believe that reaching out for legal
                        information should feel simple and approachable. You should
                        be able to explain your concern in your own words, ask
                        questions and understand the possible next steps without
                        feeling overwhelmed by complicated legal language.
                    </p>
                    <p>
                        Use this page to share your enquiry with us. Tell us what
                        kind of assistance you are looking for, and provide the
                        details that will help our team understand your request.
                        We will review your message and respond using the contact
                        information you provide.
                    </p>
                    <div class="ax24-contact-points">
                        <div class="ax24-contact-point">
                            <strong>Clear Communication</strong>
                            <span>Share your concern in simple, everyday language.</span>
                        </div>
                        <div class="ax24-contact-point">
                            <strong>Relevant Enquiries</strong>
                            <span>Choose a legal category to help us understand your needs.</span>
                        </div>
                        <div class="ax24-contact-point">
                            <strong>Convenient Contact</strong>
                            <span>Send your enquiry online whenever it suits you.</span>
                        </div>
                        <div class="ax24-contact-point">
                            <strong>A Helpful First Step</strong>
                            <span>Start by explaining what kind of guidance you need.</span>
                        </div>
                    </div>
                </div>

                <div class="ax24-contact-intro-image">
                    <img src="https://images.unsplash.com/photo-1521791136064-7986c2920216?auto=format&fit=crop&w=1000&q=85"
                         alt="Professional discussion and client communication"
                         loading="lazy" />
                </div>
            </div>
        </div>
    </section>

    <!-- CONTACT FORM AND DETAILS -->
    <section class="ax24-contact-main" id="contact-form">
        <div class="ax24-contact-container">
            <div class="ax24-contact-heading">
                <span class="ax24-contact-eyebrow">Contact Our Team</span>
                <h2>Tell Us How We Can Help</h2>
                <p>
                    Complete the form below with your contact details and a short
                    explanation of your enquiry. Please provide accurate information
                    so that we can get back to you.
                </p>
            </div>

            <div class="ax24-contact-grid">

                <div class="ax24-contact-info">
                    <h3>We Would Love To Hear From You</h3>
                    <p>
                        Have a question about a legal service or need help identifying
                        the right practice area? Send us a message. You can also use
                        the contact details below to reach our team.
                    </p>

                    <div class="ax24-contact-info-item">
                        <div class="ax24-contact-icon">✉</div>
                        <div>
                            <h4>Email Us</h4>
                            <a href="mailto:info@advocatex24.com">info@advocatex24.com</a>
                        </div>
                    </div>

                    <div class="ax24-contact-info-item">
                        <div class="ax24-contact-icon">☎</div>
                        <div>
                            <h4>Call Us</h4>
                            <p>Replace this with your official contact number.</p>
                        </div>
                    </div>

                    <div class="ax24-contact-info-item">
                        <div class="ax24-contact-icon">⌖</div>
                        <div>
                            <h4>Our Service Area</h4>
                            <p>Legal information and enquiries across India.</p>
                        </div>
                    </div>

                    <div class="ax24-contact-info-item">
                        <div class="ax24-contact-icon">◷</div>
                        <div>
                            <h4>Working Hours</h4>
                            <p>Monday to Saturday<br />Add your confirmed business hours.</p>
                        </div>
                    </div>

                    <div class="ax24-contact-disclaimer">
                        Please avoid sharing highly confidential documents,
                        passwords, financial details or sensitive personal
                        information in this initial enquiry form.
                    </div>
                </div>

                <div class="ax24-contact-form-box">
                    <h3>Submit Your Enquiry</h3>
                    <p>
                        Fields marked with an asterisk (*) are required. Our team
                        will use these details to understand and respond to your enquiry.
                    </p>

                    <asp:ValidationSummary ID="vsContact" runat="server"
                        ValidationGroup="Contact"
                        CssClass="ax24-contact-status"
                        ForeColor="Red"
                        HeaderText="Please correct the following:" />

                    <div class="ax24-contact-form-grid">

                        <div class="ax24-contact-field">
                            <label for="<%= txtFullName.ClientID %>">Full Name *</label>
                            <asp:TextBox ID="txtFullName" runat="server"
                                MaxLength="150" placeholder="Enter your full name" />
                            <asp:RequiredFieldValidator ID="rfvName" runat="server"
                                ControlToValidate="txtFullName" ValidationGroup="Contact"
                                ErrorMessage="Please enter your full name."
                                Display="None" />
                        </div>

                        <div class="ax24-contact-field">
                            <label for="<%= txtEmail.ClientID %>">Email Address *</label>
                            <asp:TextBox ID="txtEmail" runat="server"
                                TextMode="Email" MaxLength="150"
                                placeholder="name@example.com" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                ControlToValidate="txtEmail" ValidationGroup="Contact"
                                ErrorMessage="Please enter your email address."
                                Display="None" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                ControlToValidate="txtEmail" ValidationGroup="Contact"
                                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                                ErrorMessage="Please enter a valid email address."
                                Display="None" />
                        </div>

                        <div class="ax24-contact-field">
                            <label for="<%= txtPhone.ClientID %>">Phone Number *</label>
                            <asp:TextBox ID="txtPhone" runat="server"
                                MaxLength="20" placeholder="Enter your phone number" />
                            <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                                ControlToValidate="txtPhone" ValidationGroup="Contact"
                                ErrorMessage="Please enter your phone number."
                                Display="None" />
                        </div>

                        <div class="ax24-contact-field">
                            <label for="<%= ddlEnquiryType.ClientID %>">Legal Enquiry Type *</label>
                            <asp:DropDownList ID="ddlEnquiryType" runat="server">
                                <asp:ListItem Text="Select a legal category" Value="" />
                                <asp:ListItem Text="Criminal Law" Value="Criminal Law" />
                                <asp:ListItem Text="Civil Law" Value="Civil Law" />
                                <asp:ListItem Text="Family and Matrimonial Law" Value="Family and Matrimonial Law" />
                                <asp:ListItem Text="Property and Real Estate Law" Value="Property and Real Estate Law" />
                                <asp:ListItem Text="Corporate and Business Law" Value="Corporate and Business Law" />
                                <asp:ListItem Text="Consumer Protection" Value="Consumer Protection" />
                                <asp:ListItem Text="Employment and Labour Law" Value="Employment and Labour Law" />
                                <asp:ListItem Text="Cyber Crime and IT Law" Value="Cyber Crime and IT Law" />
                                <asp:ListItem Text="Documentation and Agreements" Value="Documentation and Agreements" />
                                <asp:ListItem Text="Other Legal Enquiry" Value="Other Legal Enquiry" />
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvType" runat="server"
                                ControlToValidate="ddlEnquiryType" InitialValue=""
                                ValidationGroup="Contact"
                                ErrorMessage="Please select an enquiry category."
                                Display="None" />
                        </div>
                        <div class="ax24-contact-field">
                            <label for="<%= txtCompany.ClientID %>">Company Name (Optional)</label>
                            <asp:TextBox ID="txtCompany" runat="server"
                                MaxLength="200"
                                placeholder="Enter company name" />
                        </div>
                        <div class="ax24-contact-field">
                            <label for="<%= ddlBudget.ClientID %>">Estimated Budget (Optional)</label>
                            <asp:DropDownList ID="ddlBudget" runat="server">
                                <asp:ListItem Text="Select Budget" Value="" />
                                <asp:ListItem Text="Below ₹10,000" Value="Below ₹10,000" />
                                <asp:ListItem Text="₹10,000 - ₹25,000" Value="₹10,000 - ₹25,000" />
                                <asp:ListItem Text="₹25,000 - ₹50,000" Value="₹25,000 - ₹50,000" />
                                <asp:ListItem Text="₹50,000 - ₹1,00,000" Value="₹50,000 - ₹1,00,000" />
                                <asp:ListItem Text="Above ₹1,00,000" Value="Above ₹1,00,000" />
                                <asp:ListItem Text="Not Decided" Value="Not Decided" />
                            </asp:DropDownList>
                        </div>
                        <div class="ax24-contact-field full">
                            <label for="<%= txtSubject.ClientID %>">Subject</label>
                            <asp:TextBox ID="txtSubject" runat="server"
                                MaxLength="200" placeholder="Brief subject of your enquiry" />
                        </div>

                        <div class="ax24-contact-field full">
                            <label for="<%= txtMessage.ClientID %>">How Can We Help You? *</label>
                            <asp:TextBox ID="txtMessage" runat="server"
                                TextMode="MultiLine" MaxLength="5000"
                                placeholder="Please explain your question or concern in your own words..." />
                            <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                                ControlToValidate="txtMessage" ValidationGroup="Contact"
                                ErrorMessage="Please enter your message."
                                Display="None" />
                        </div>

                    </div>

                    <label class="ax24-contact-consent">
                        <asp:CheckBox ID="chkConsent" runat="server" />
                        <span>
                            I confirm that the information provided is accurate and
                            agree that AdvocateX24 may contact me regarding this enquiry.
                        </span>
                    </label>

                    <asp:CustomValidator ID="cvConsent" runat="server"
                        ValidationGroup="Contact"
                        ErrorMessage="Please confirm that we may contact you."
                        Display="None"
                        OnServerValidate="cvConsent_ServerValidate" />

                    <!-- Honeypot field to discourage automated spam -->
                    <div style="position:absolute;left:-10000px;top:auto;width:1px;height:1px;overflow:hidden" aria-hidden="true">
                        <asp:TextBox ID="txtWebsite" runat="server" TabIndex="-1" autocomplete="off" />
                    </div>

                    <asp:Button ID="btnSubmit" runat="server"
                        Text="Submit Enquiry →"
                        CssClass="ax24-contact-submit"
                        ValidationGroup="Contact"
                        OnClick="btnSubmit_Click" />

                    <asp:Label ID="lblMessage" runat="server"
                        CssClass="ax24-contact-status"
                        EnableViewState="false" />
                </div>

            </div>
        </div>
    </section>

    <!-- PRACTICE AREAS -->
    <section class="ax24-contact-areas">
        <div class="ax24-contact-container">
            <div class="ax24-contact-heading">
                <span class="ax24-contact-eyebrow">Areas Of Legal Interest</span>
                <h2>What Kind Of Legal Assistance Are You Looking For?</h2>
                <p>
                    Legal matters can involve different rights, responsibilities
                    and procedures. Selecting the area closest to your concern
                    helps us understand the nature of your enquiry.
                </p>
            </div>

            <div class="ax24-contact-area-grid">
                <div class="ax24-contact-area-card">
                    <h3>Criminal Law</h3>
                    <p>Questions involving criminal allegations, complaints, bail, investigations and related legal procedures.</p>
                </div>
                <div class="ax24-contact-area-card">
                    <h3>Civil Law</h3>
                    <p>Concerns involving disputes, recovery matters, civil claims, injunctions and other civil proceedings.</p>
                </div>
                <div class="ax24-contact-area-card">
                    <h3>Family Law</h3>
                    <p>Enquiries relating to matrimonial disputes, divorce, maintenance, child custody and family matters.</p>
                </div>
                <div class="ax24-contact-area-card">
                    <h3>Property Law</h3>
                    <p>Questions about property transactions, ownership, possession, documentation and property disputes.</p>
                </div>
                <div class="ax24-contact-area-card">
                    <h3>Corporate Law</h3>
                    <p>Business-related legal concerns, commercial agreements, compliance and corporate documentation.</p>
                </div>
                <div class="ax24-contact-area-card">
                    <h3>Cyber and IT Law</h3>
                    <p>Enquiries about online fraud, cyber complaints, digital issues and technology-related legal concerns.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- HOW IT WORKS -->
    <section class="ax24-contact-process">
        <div class="ax24-contact-container">
            <div class="ax24-contact-heading">
                <span class="ax24-contact-eyebrow">A Simple Process</span>
                <h2>What Happens After You Contact Us?</h2>
                <p>
                    We want the process of reaching out to be straightforward.
                    Here is what you can expect after submitting your enquiry.
                </p>
            </div>

            <div class="ax24-contact-steps">
                <div class="ax24-contact-step">
                    <span>01</span>
                    <h3>Share Your Enquiry</h3>
                    <p>
                        Complete the contact form with your name, contact details
                        and a brief explanation of the matter you want to discuss.
                    </p>
                </div>
                <div class="ax24-contact-step">
                    <span>02</span>
                    <h3>Our Team Reviews It</h3>
                    <p>
                        Your enquiry is recorded and made available to our team
                        for review. We use the selected category to understand
                        the general nature of your request.
                    </p>
                </div>
                <div class="ax24-contact-step">
                    <span>03</span>
                    <h3>We Get Back To You</h3>
                    <p>
                        We use the email address or phone number you provide
                        to respond to your enquiry and explain any appropriate
                        next steps.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- FAQ -->
    <section class="ax24-contact-faq">
        <div class="ax24-contact-container">
            <div class="ax24-contact-heading">
                <span class="ax24-contact-eyebrow">Frequently Asked Questions</span>
                <h2>Before You Send Your Enquiry</h2>
                <p>
                    Here are answers to some common questions visitors may have
                    before contacting AdvocateX24.
                </p>
            </div>

            <div class="ax24-contact-faq-list">
                <div class="ax24-contact-faq-item">
                    <h3>1. How can I contact AdvocateX24?</h3>
                    <p>
                        You can submit your details through the enquiry form on
                        this page or use the official email and telephone details
                        displayed here. Please make sure your contact information
                        is correct so that we can respond.
                    </p>
                </div>
                <div class="ax24-contact-faq-item">
                    <h3>2. What information should I include in my enquiry?</h3>
                    <p>
                        Start with a brief explanation of your concern, the type
                        of legal matter involved and the kind of information or
                        assistance you are seeking. Avoid including passwords,
                        bank details or unnecessary sensitive personal information.
                    </p>
                </div>
                <div class="ax24-contact-faq-item">
                    <h3>3. Can I contact you about any type of legal matter?</h3>
                    <p>
                        You can submit general enquiries across the legal
                        categories listed in the form. If your matter falls
                        outside those categories, select Other Legal Enquiry
                        and explain your concern.
                    </p>
                </div>
                <div class="ax24-contact-faq-item">
                    <h3>4. Does submitting this form mean I have hired a lawyer?</h3>
                    <p>
                        No. Submitting an enquiry is only an initial communication.
                        It does not automatically create an advocate-client
                        relationship or mean that a lawyer has agreed to represent you.
                    </p>
                </div>
                <div class="ax24-contact-faq-item">
                    <h3>5. Can I use this form for an urgent legal matter?</h3>
                    <p>
                        The online form is intended for general enquiries and
                        should not be treated as an emergency service. If you
                        face an immediate threat or urgent situation, contact
                        the appropriate emergency services or authorities directly.
                    </p>
                </div>
                <div class="ax24-contact-faq-item">
                    <h3>6. Will my enquiry be saved?</h3>
                    <p>
                        Enquiries submitted successfully through this form are
                        recorded in the website's contact enquiry database and
                        an email notification is sent to the configured recipient.
                    </p>
                </div>
            </div>

            <div class="ax24-contact-disclaimer">
                <strong>Important Legal Notice:</strong> The information on this
                website is intended for general informational purposes. Sending
                an enquiry does not constitute legal advice, establish an
                advocate-client relationship or guarantee acceptance of a matter.
                Please obtain advice from a qualified legal professional who
                can consider the facts and documents relevant to your situation.
            </div>
        </div>
    </section>

    <!-- FINAL CTA -->
    <section class="ax24-contact-cta">
        <div class="ax24-contact-container">
            <h2>Not Sure Where To Start? Start With A Conversation.</h2>
            <p>
                You do not need to know every legal term to explain your concern.
                Share what is happening, ask your question and take an informed
                first step towards understanding your options.
            </p>
            <a href="#contact-form">Send Your Enquiry</a>
        </div>
    </section>

</div>

</asp:Content>
