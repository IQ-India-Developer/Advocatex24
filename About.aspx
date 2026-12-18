<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Advocate24.About" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="ax24-about-page">

    <!-- =========================================
         SECTION 1: HERO
    ========================================== -->

    <section class="ax24-about-hero">
        <div class="container ax24-about-container">
            <div class="row align-items-center">

                <div class="col-lg-7">
                    <div class="ax24-about-hero-content">

                        <span class="ax24-about-hero-label">
                            <i class="fas fa-scale-balanced"></i>
                            About Advocatex24
                        </span>

                        <h1>
                            Making Legal Services
                            <span>More Accessible in _#City#_</span>
                        </h1>

                        <p>
                            Advocatex24 is a legal services discovery and information
                            platform designed to help individuals, families and
                            businesses explore legal information, understand their
                            options and connect with relevant legal support.
                        </p>

                        <p>
                            Whether you are looking for legal guidance in
                            _#City#_ or exploring legal services around
                            _#Area#_, our platform aims to make your search
                            more organised, accessible and informative.
                        </p>

                        <div class="ax24-about-hero-actions">
                            <a href="Contact.aspx" class="ax24-about-btn">
                                Contact Us
                                <i class="fas fa-arrow-right"></i>
                            </a>

                            <a href="Practice-Area-in-_#City#_" class="ax24-about-btn-outline">
                                Explore Legal Services
                            </a>
                        </div>

                    </div>
                </div>

                <div class="col-lg-5">
                    <div class="ax24-about-hero-visual">

                        <div class="ax24-about-hero-decoration"></div>

                        <div class="ax24-about-hero-image-wrap">

                            <img
                                src="https://images.unsplash.com/photo-1521791136064-7986c2920216?auto=format&fit=crop&w=1000&q=85"
                                class="ax24-about-hero-image"
                                alt="Legal Services and Legal Support in India"
                                loading="eager" />

                            <div class="ax24-about-hero-image-overlay"></div>

                        </div>

                    </div>
                </div>

            </div>
        </div>
    </section>


    <!-- =========================================
         SECTION 2: INTRODUCTION
    ========================================== -->

    <section class="ax24-about-intro">
        <div class="container ax24-about-container">

            <div class="ax24-about-intro-card">

                <div class="row align-items-center">

                    <div class="col-lg-8">

                        <span class="ax24-about-kicker">
                            WHO WE ARE
                        </span>

                        <h2>
                            Explore Legal Services with Greater Clarity
                        </h2>

                        <p>
                            Understanding legal matters can be challenging when
                            information is scattered across different sources.
                            Finding relevant legal professionals, identifying
                            applicable laws and understanding available legal
                            options can take considerable time.
                        </p>

                        <p>
                            Advocatex24 aims to simplify this initial discovery
                            process by bringing legal information, practice areas
                            and legal service resources together in one place.
                            Our objective is to help people make more informed
                            decisions when exploring legal support.
                        </p>

                    </div>

                    <div class="col-lg-4">

                        <div class="ax24-about-intro-highlight">

                            <i class="fas fa-lightbulb"></i>

                            <h3>Our Approach</h3>

                            <p>
                                Clear information, organised legal resources
                                and a simpler way to explore legal services
                                in _#City#_ and _#Area#_.
                            </p>

                        </div>

                    </div>

                </div>

            </div>

        </div>
    </section>


    <!-- =========================================
         SECTION 3: ABOUT THE PLATFORM
    ========================================== -->

    <section class="ax24-about-section ax24-about-platform ax24-about-section">

        <div class="container ax24-about-container">

            <div class="row align-items-center">

                <div class="col-lg-6">

                    <div class="ax24-about-platform-visual">

                        <div class="ax24-about-platform-decoration"></div>

                        <img
                            src="<%= ResolveUrl("~/Images/about-platform.jpg") %>"
                            class="ax24-about-platform-image"
                            alt="Legal Information and Legal Services Platform"
                            loading="lazy" />

                    </div>

                </div>

                <div class="col-lg-6">

                    <div class="ax24-about-platform-content">

                        <span class="ax24-about-kicker">
                            ABOUT ADVOCATEX24
                        </span>

                        <h2>
                            Your Platform to Explore Legal Services in
                            _#City#_ and _#Area#_
                        </h2>

                        <p>
                            Advocatex24 is designed to make the process of
                            exploring legal services easier to understand.
                            The platform brings together information about
                            different legal practice areas, legal topics,
                            court-related resources and available support options.
                        </p>

                        <p>
                            From civil and criminal matters to family disputes,
                            property concerns, business matters and documentation,
                            users can explore relevant legal information based
                            on their requirements.
                        </p>

                        <p>
                            Our focus is on providing an organised starting point
                            for people searching for legal services in their
                            city and locality.
                        </p>

                        <ul class="ax24-about-check-list">

                            <li>
                                <i class="fas fa-check-circle"></i>
                                Explore different legal practice areas.
                            </li>

                            <li>
                                <i class="fas fa-check-circle"></i>
                                Access useful legal information and resources.
                            </li>

                            <li>
                                <i class="fas fa-check-circle"></i>
                                Discover location-oriented legal service information.
                            </li>

                            <li>
                                <i class="fas fa-check-circle"></i>
                                Understand available legal support options.
                            </li>

                        </ul>

                        <a href="Contact.aspx" class="ax24-about-btn">
                            Get in Touch
                            <i class="fas fa-arrow-right"></i>
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- =========================================
         SECTION 4: MISSION AND VISION
    ========================================== -->

    <section class="ax24-about-section ax24-about-purpose">

        <div class="container ax24-about-container">

            <div class="ax24-about-heading">

                <span class="ax24-about-kicker">
                    OUR PURPOSE
                </span>

                <h2>Our Mission and Vision</h2>

                <p>
                    We believe that access to understandable legal information
                    is an important first step towards making informed decisions.
                </p>

            </div>

            <div class="row g-4">

                <div class="col-md-6">

                    <div class="ax24-about-purpose-card">

                        <div class="ax24-about-purpose-icon">
                            <i class="fas fa-bullseye"></i>
                        </div>

                        <h3>Our Mission</h3>

                        <p>
                            Our mission is to make legal information and legal
                            service discovery more accessible, organised and
                            understandable. We aim to help individuals and
                            businesses explore relevant legal resources and
                            identify suitable support options for their needs.
                        </p>

                    </div>

                </div>

                <div class="col-md-6">

                    <div class="ax24-about-purpose-card">

                        <div class="ax24-about-purpose-icon">
                            <i class="fas fa-eye"></i>
                        </div>

                        <h3>Our Vision</h3>

                        <p>
                            Our vision is to build a trusted and accessible
                            digital destination where people can explore
                            legal information, understand different legal
                            practice areas and discover legal service
                            resources across India.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- =========================================
         SECTION 5: OUR VALUES
    ========================================== -->

    <section class="ax24-about-section ax24-about-values">

        <div class="container ax24-about-container">

            <div class="ax24-about-heading">

                <span class="ax24-about-kicker">
                    WHAT GUIDES US
                </span>

                <h2>Our Core Values</h2>

                <p>
                    The principles that guide our approach to legal information,
                    service discovery and user experience.
                </p>

            </div>

            <div class="row g-4">

                <div class="col-lg-3 col-sm-6">

                    <div class="ax24-about-value-card">

                        <div class="ax24-about-value-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>

                        <h3>Trust</h3>

                        <p>
                            We value transparency and aim to provide
                            clear and responsible information to users.
                        </p>

                    </div>

                </div>

                <div class="col-lg-3 col-sm-6">

                    <div class="ax24-about-value-card">

                        <div class="ax24-about-value-icon">
                            <i class="fas fa-book-open"></i>
                        </div>

                        <h3>Clarity</h3>

                        <p>
                            We aim to present legal topics and service
                            information in an organised and understandable way.
                        </p>

                    </div>

                </div>

                <div class="col-lg-3 col-sm-6">

                    <div class="ax24-about-value-card">

                        <div class="ax24-about-value-icon">
                            <i class="fas fa-users"></i>
                        </div>

                        <h3>Accessibility</h3>

                        <p>
                            We want users to have a convenient starting
                            point for exploring legal information and resources.
                        </p>

                    </div>

                </div>

                <div class="col-lg-3 col-sm-6">

                    <div class="ax24-about-value-card">

                        <div class="ax24-about-value-icon">
                            <i class="fas fa-handshake"></i>
                        </div>

                        <h3>Responsibility</h3>

                        <p>
                            We encourage informed decisions and responsible
                            engagement with legal professionals.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- =========================================
         SECTION 6: LEGAL SUPPORT AREAS
    ========================================== -->

    <section class="ax24-about-section ax24-about-support">

        <div class="container ax24-about-container">

            <div class="ax24-about-support-box">

                <div class="row align-items-center">

                    <div class="col-lg-7">

                        <span class="ax24-about-kicker">
                            EXPLORE LEGAL INFORMATION
                        </span>

                        <h2>
                            Different Legal Practice Areas Under One Platform
                        </h2>

                        <p>
                            Legal requirements can vary depending on the nature
                            of a matter. Advocatex24 helps users explore
                            information across different legal practice areas
                            and understand where to begin.
                        </p>

                        <p>
                            Whether you are researching a personal legal issue
                            or looking for information related to a business
                            requirement, explore the available categories
                            to learn more.
                        </p>

                        <a href="Practice-Area-in-_#City#_" class="ax24-about-btn">
                            Explore Practice Areas
                            <i class="fas fa-arrow-right"></i>
                        </a>

                    </div>

                    <div class="col-lg-5">

                        <div class="ax24-about-support-list">

                            <div class="ax24-about-support-item">
                                <i class="fas fa-check-circle"></i>
                                Civil Law
                            </div>

                            <div class="ax24-about-support-item">
                                <i class="fas fa-check-circle"></i>
                                Criminal Law
                            </div>

                            <div class="ax24-about-support-item">
                                <i class="fas fa-check-circle"></i>
                                Family Law
                            </div>

                            <div class="ax24-about-support-item">
                                <i class="fas fa-check-circle"></i>
                                Property Law
                            </div>

                            <div class="ax24-about-support-item">
                                <i class="fas fa-check-circle"></i>
                                Corporate Law
                            </div>

                            <div class="ax24-about-support-item">
                                <i class="fas fa-check-circle"></i>
                                Consumer Law
                            </div>

                            <div class="ax24-about-support-item">
                                <i class="fas fa-check-circle"></i>
                                Labour Law
                            </div>

                            <div class="ax24-about-support-item">
                                <i class="fas fa-check-circle"></i>
                                Documentation
                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- =========================================
         SECTION 7: LOCATION-BASED INFORMATION
    ========================================== -->

    <section class="ax24-about-section ax24-about-location">

        <div class="container ax24-about-container">

            <div class="ax24-about-location-card">

                <div class="row align-items-center">

                    <div class="col-lg-8">

                        <span class="ax24-about-kicker">
                            LOCAL LEGAL INFORMATION
                        </span>

                        <h2>
                            Explore Legal Services in _#City#_ and _#Area#_
                        </h2>

                        <p>
                            Finding relevant legal information often begins
                            with understanding the services available in
                            your location. Advocatex24 aims to organise
                            location-oriented legal information so users
                            can explore relevant resources more conveniently.
                        </p>

                        <p>
                            Explore legal practice areas, understand common
                            legal concerns and discover available legal
                            service resources related to _#City#_ and
                            _#Area#_.
                        </p>

                    </div>

                    <div class="col-lg-4">

                        <div class="ax24-about-location-highlight">

                            <i class="fas fa-map-marker-alt"></i>

                            <h3>Local Legal Discovery</h3>

                            <p>
                                Explore legal information relevant to your
                                city, area and requirements.
                            </p>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- =========================================
         SECTION 8: LEGALEX SERVICES LLP
    ========================================== -->

    <section class="ax24-about-section">

        <div class="container ax24-about-container">

            <div class="row align-items-center">

                <div class="col-lg-7">

                    <span class="ax24-about-kicker">
                        OUR ORGANISATION
                    </span>

                    <h2 style="font-size:32px; margin:12px 0 20px;">
                        Powered by Legalex Services LLP
                    </h2>

                    <p>
                        Advocatex24 is associated with Legalex Services LLP.
                        The platform reflects our focus on developing accessible
                        digital resources that help people explore legal
                        information and legal service options.
                    </p>

                    <p>
                        Through Advocatex24, we aim to create a structured
                        online experience where users can discover legal
                        topics, explore practice areas and access relevant
                        information according to their requirements.
                    </p>

                    <p>
                        Our objective is to make the initial process of
                        understanding and exploring legal services simpler
                        through a user-friendly digital platform.
                    </p>

                </div>

                <div class="col-lg-5">

                    <div style="padding:35px; text-align:center; border:1px solid #e5eaf0; border-radius:13px; background:#f7f9fc;">

                        <%-- Replace this placeholder with your actual company logo.
                        Uncomment the image below and update the image path.

                        <img src="<%= ResolveUrl("~/Images/Legalex-Services-Logo.png") %>"
                             alt="Legalex Services LLP Logo"
                             style="width:180px; height:120px; object-fit:contain;" />

                        --%>

                        <div style="font-size:42px; color:#d5ad62;">
                            <i class="fas fa-building"></i>
                        </div>

                        <h3 style="margin-top:15px;">
                            Legalex Services LLP
                        </h3>

                        <p style="font-size:11px; margin-bottom:0;">
                            Building accessible digital resources
                            for legal service discovery.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </section>


    <!-- =========================================
         SECTION 9: FINAL CTA
    ========================================== -->

    <section class="ax24-about-cta">

        <div class="container ax24-about-container">

            <div class="ax24-about-cta-content">

                <span class="ax24-about-kicker">
                    START EXPLORING
                </span>

                <h2>
                    Looking for Legal Information or Support?
                </h2>

                <p>
                    Explore legal practice areas, discover useful legal
                    information and learn about available legal service
                    resources for your requirements in _#City#_ and
                    _#Area#_.
                </p>

                <div class="ax24-about-cta-actions">

                    <a href="Practice-Area-in-_#City#_" class="ax24-about-btn">
                        Explore Legal Services
                        <i class="fas fa-arrow-right"></i>
                    </a>

                    <a href="Contact.aspx" class="ax24-about-btn-outline">
                        Contact Us
                    </a>

                </div>

            </div>

        </div>

    </section>


    <!-- =========================================
         SECTION 10: DISCLAIMER
    ========================================== -->

    <section style="padding:25px 0; background:#fff; border-top:1px solid #e5eaf0;">

        <div class="container ax24-about-container">

            <p style="margin:0; font-size:10px; line-height:1.8; text-align:center;">

                <strong>Disclaimer:</strong>
                Advocatex24 is a legal information and service discovery
                platform. Information available on the website is intended
                for general informational purposes and should not be treated
                as legal advice. Users should consult a qualified legal
                professional for advice concerning their specific matters.
                No particular legal outcome is guaranteed.

            </p>

        </div>

    </section>

</div>

</asp:Content>
