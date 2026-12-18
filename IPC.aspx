<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="IPC.aspx.cs" Inherits="Advocate24.IPC" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>

/* =====================================================
   ADVOCATE24 - IPC SECTION 497
   Premium Theme: Navy Blue | Golden | White
===================================================== */

:root {
    --law497-navy: #102b4e;
    --law497-dark: #091d35;
    --law497-blue: #193e68;
    --law497-gold: #bd9652;
    --law497-gold-light: #e4c78f;
    --law497-gold-dark: #987139;
    --law497-white: #ffffff;
    --law497-bg: #f4f6f9;
    --law497-text: #28374a;
    --law497-muted: #65758a;
    --law497-border: #e3e8ef;
    --law497-shadow: 0 12px 35px rgba(16,43,78,.08);
}

/* GLOBAL */

.law497-container {
    max-width: 1200px;
    margin: auto;
}

.law497-page,
.law497-page * {
    box-sizing: border-box;
}

.law497-page {
    font-family: 'Inter', 'Segoe UI', Arial, sans-serif;
    color: var(--law497-text);
}

.law497-section {
    position: relative;
    padding: 85px 0;
}

.law497-section-white {
    background: #fff;
}

.law497-section-light,
.law497-section-rose {
    background: var(--law497-bg);
}

/* HERO */

.law497-hero {
    position: relative;
    overflow: hidden;
    padding: 100px 0 110px;
    color: white;
    background:
        radial-gradient(circle at 85% 20%, rgba(189,150,82,.19), transparent 30%),
        linear-gradient(120deg, #091d35, #102b4e 58%, #193e68);
}

.law497-hero::before {
    content: "";
    position: absolute;
    width: 420px;
    height: 420px;
    right: -140px;
    top: -190px;
    border: 1px solid rgba(228,199,143,.2);
    border-radius: 50%;
    box-shadow: 0 0 0 35px rgba(228,199,143,.03),
                0 0 0 75px rgba(228,199,143,.025);
}

.law497-hero::after {
    content: "";
    position: absolute;
    width: 220px;
    height: 220px;
    left: -120px;
    bottom: -120px;
    border: 1px solid rgba(255,255,255,.09);
    border-radius: 50%;
}

.law497-hero .row {
    position: relative;
    z-index: 1;
}

.law497-hero .hero-label {
    display: inline-flex;
    align-items: center;
    gap: 10px;
    padding: 10px 17px;
    margin-bottom: 24px;
    color: var(--law497-gold-light);
    background: rgba(189,150,82,.10);
    border: 1px solid rgba(228,199,143,.35);
    border-radius: 50px;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 1.2px;
    text-transform: uppercase;
}

.law497-hero .hero-label i {
    color: var(--law497-gold-light);
}

.law497-hero h1 {
    color: #fff;
    font-size: clamp(34px,4.2vw,53px);
    font-weight: 750;
    line-height: 1.2;
    letter-spacing: -1px;
    margin-bottom: 22px;
}

.law497-hero h1 span {
    color: var(--law497-gold-light);
}

.law497-hero .hero-description {
    max-width: 690px;
    color: #d0dae7;
    font-size: 16px;
    line-height: 1.9;
    margin-bottom: 30px;
}

/* BUTTONS */

.law497-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 14px 25px;
    margin: 5px 10px 5px 0;
    background: var(--law497-gold);
    border: 1px solid var(--law497-gold);
    border-radius: 6px;
    color: var(--law497-dark) !important;
    text-decoration: none !important;
    font-size: 14px;
    font-weight: 750;
    transition: .3s ease;
}

.law497-btn:hover {
    background: var(--law497-gold-light);
    border-color: var(--law497-gold-light);
    transform: translateY(-3px);
    box-shadow: 0 8px 22px rgba(189,150,82,.2);
}

.law497-btn-outline {
    color: #fff !important;
    background: transparent;
    border-color: rgba(255,255,255,.5);
}

.law497-btn-outline:hover {
    color: var(--law497-navy) !important;
    background: white;
    border-color: white;
}

/* HERO CARD */

.law497-hero-card {
    position: relative;
    padding: 35px;
    margin-left: 25px;
    color: var(--law497-text);
    background: #fff;
    border: 1px solid rgba(228,199,143,.7);
    border-radius: 12px;
    box-shadow: 0 20px 55px rgba(0,0,0,.2);
}

.law497-hero-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 5px;
    background: linear-gradient(90deg,var(--law497-gold-dark),var(--law497-gold-light));
    border-radius: 12px 12px 0 0;
}

.law497-hero-card .hero-card-top {
    padding-bottom: 20px;
    margin-bottom: 20px;
    border-bottom: 1px solid var(--law497-border);
}

.law497-hero-card h3 {
    color: var(--law497-navy);
    font-size: 22px;
    font-weight: 750;
    margin-bottom: 12px;
}

.law497-hero-card .year {
    display: inline-block;
    padding: 7px 17px;
    color: var(--law497-gold-dark);
    background: #f5eee1;
    border-radius: 5px;
    font-size: 14px;
    font-weight: 800;
}

.law497-hero-card p {
    color: var(--law497-muted);
    font-size: 14px;
    line-height: 1.7;
    margin-top: 12px;
}

.law497-hero-card ul {
    padding: 0;
    margin: 0;
    list-style: none;
}

.law497-hero-card li {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    padding: 11px 0;
    color: var(--law497-text);
    border-bottom: 1px solid #edf0f4;
    font-size: 14px;
    line-height: 1.6;
}

.law497-hero-card li:last-child {
    border: 0;
}

.law497-hero-card li i {
    color: var(--law497-gold-dark);
    margin-top: 3px;
}

/* INFORMATION STRIP */

.law497-info-strip {
    position: relative;
    z-index: 2;
    margin-top: -36px;
}

.law497-info-box {
    height: 100%;
    padding: 25px 15px;
    text-align: center;
    background: white;
    border: 1px solid var(--law497-border);
    border-bottom: 3px solid var(--law497-gold);
    border-radius: 8px;
    box-shadow: var(--law497-shadow);
    transition: .3s ease;
}

.law497-info-box:hover {
    transform: translateY(-5px);
    box-shadow: 0 18px 35px rgba(16,43,78,.12);
}

.law497-info-box h4 {
    color: var(--law497-navy);
    font-size: 23px;
    font-weight: 800;
    margin-bottom: 8px;
}

.law497-info-box p {
    color: var(--law497-muted);
    font-size: 13px;
    line-height: 1.5;
    margin: 0;
}

/* SECTION HEADINGS */

.law497-subheading {
    max-width: 850px;
    margin: 0 auto 45px;
    text-align: center;
}

.law497-tag {
    display: inline-block;
    padding: 8px 17px;
    margin-bottom: 17px;
    color: var(--law497-gold-dark);
    background: #f5eee1;
    border: 1px solid #ead9b9;
    border-radius: 4px;
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 1.2px;
    text-transform: uppercase;
}

.law497-heading {
    color: var(--law497-navy);
    font-size: clamp(27px,3.2vw,39px);
    font-weight: 750;
    line-height: 1.3;
    margin-bottom: 17px;
}

.law497-heading span {
    color: var(--law497-gold-dark);
}

.law497-subheading > p {
    color: var(--law497-muted);
    font-size: 15px;
    line-height: 1.9;
    margin: 0;
}

/* CONTENT BOX */

.law497-content-box {
    padding: 35px 40px;
    margin-bottom: 30px;
    background: white;
    border: 1px solid var(--law497-border);
    border-radius: 10px;
    box-shadow: 0 8px 30px rgba(16,43,78,.045);
}

.law497-content-box h3 {
    position: relative;
    padding-left: 18px;
    margin: 27px 0 16px;
    color: var(--law497-navy);
    font-size: 21px;
    font-weight: 750;
    line-height: 1.45;
}

.law497-content-box h3:first-child {
    margin-top: 0;
}

.law497-content-box h3::before {
    content: "";
    position: absolute;
    left: 0;
    top: 4px;
    width: 4px;
    height: 25px;
    background: var(--law497-gold);
    border-radius: 5px;
}

.law497-content-box p {
    color: #536276;
    font-size: 15px;
    line-height: 1.95;
    margin-bottom: 18px;
}

/* HIGHLIGHT */

.law497-highlight {
    padding: 22px 25px;
    margin: 27px 0;
    background: #f8f5ee;
    border-left: 4px solid var(--law497-gold);
    border-radius: 5px;
}

.law497-highlight p {
    color: var(--law497-navy);
    font-size: 14px;
    font-weight: 600;
    line-height: 1.85;
    margin: 0;
}

/* GENERAL CARDS */

.law497-card {
    position: relative;
    height: 100%;
    padding: 30px 28px;
    overflow: hidden;
    background: white;
    border: 1px solid var(--law497-border);
    border-radius: 10px;
    box-shadow: 0 7px 25px rgba(16,43,78,.045);
    transition: .3s ease;
}

.law497-card::after {
    content: "";
    position: absolute;
    bottom: 0;
    left: 0;
    width: 0;
    height: 3px;
    background: var(--law497-gold);
    transition: .3s ease;
}

.law497-card:hover {
    transform: translateY(-6px);
    border-color: #d9c397;
    box-shadow: 0 18px 38px rgba(16,43,78,.11);
}

.law497-card:hover::after {
    width: 100%;
}

.law497-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 58px;
    height: 58px;
    margin-bottom: 22px;
    color: var(--law497-gold-dark);
    background: #f5eee1;
    border: 1px solid #ead9b9;
    border-radius: 9px;
    font-size: 23px;
    transition: .3s ease;
}

.law497-card:hover .law497-icon {
    color: var(--law497-gold-light);
    background: var(--law497-navy);
    border-color: var(--law497-navy);
}

.law497-card h3 {
    color: var(--law497-navy);
    font-size: 19px;
    font-weight: 750;
    line-height: 1.45;
    margin-bottom: 13px;
}

.law497-card p {
    color: var(--law497-muted);
    font-size: 14px;
    line-height: 1.85;
    margin: 0;
}

/* TIMELINE - LIGHT BACKGROUND */

.law497-timeline {
    position: relative;
    max-width: 950px;
    margin: 50px auto 0;
    padding-left: 42px;
}

.law497-timeline::before {
    content: "";
    position: absolute;
    top: 10px;
    bottom: 10px;
    left: 10px;
    width: 3px;
    background: linear-gradient(to bottom,#bd9652,#d9bd83,#bd9652);
}

.law497-timeline-item {
    position: relative;
    padding-bottom: 32px;
}

.law497-timeline-item:last-child {
    padding-bottom: 0;
}

.law497-timeline-dot {
    position: absolute;
    top: 12px;
    left: -40px;
    z-index: 2;
    width: 20px;
    height: 20px;
    background: var(--law497-gold);
    border: 4px solid var(--law497-navy);
    outline: 2px solid var(--law497-gold);
    border-radius: 50%;
}

.law497-timeline-content {
    padding: 28px 32px;
    background: #fff;
    border: 1px solid #e1e6ed;
    border-left: 4px solid var(--law497-gold);
    border-radius: 9px;
    box-shadow: 0 8px 25px rgba(16,43,78,.07);
    transition: .3s ease;
}

.law497-timeline-content:hover {
    background: #fff;
    border-color: #d6bd8c;
    transform: translateX(5px);
    box-shadow: 0 15px 35px rgba(16,43,78,.12);
}

.law497-timeline-content .timeline-date {
    display: inline-block;
    padding: 8px 16px;
    margin-bottom: 15px;
    color: var(--law497-gold-dark);
    background: #f5eee1;
    border: 1px solid #e7d4ad;
    border-radius: 5px;
    font-size: 13px;
    font-weight: 800;
}

.law497-timeline-content h3 {
    color: var(--law497-navy);
    font-size: 21px;
    font-weight: 750;
    line-height: 1.4;
    margin: 0 0 12px;
}

.law497-timeline-content p {
    color: #58677a;
    font-size: 15px;
    line-height: 1.85;
    margin: 0;
}

/* JUDGMENT SECTION */

.law497-judgment {
    background: var(--law497-dark);
}

.law497-judgment .law497-heading {
    color: white;
}

.law497-judgment .law497-subheading > p {
    color: #c2cede;
}

.law497-judgment-card {
    height: 100%;
    padding: 30px;
    background: rgba(255,255,255,.055);
    border: 1px solid rgba(228,199,143,.19);
    border-radius: 9px;
    transition: .3s ease;
}

.law497-judgment-card:hover {
    background: rgba(255,255,255,.10);
    border-color: var(--law497-gold);
    transform: translateY(-5px);
}

.law497-judgment-card h3 {
    color: var(--law497-gold-light);
    font-size: 19px;
    font-weight: 750;
    margin-bottom: 15px;
}

.law497-judgment-card p {
    color: #c2cede;
    font-size: 14px;
    line-height: 1.9;
    margin: 0;
}

/* LEGAL POSITION */

.law497-law-card {
    height: 100%;
    padding: 30px;
    background: white;
    border: 1px solid var(--law497-border);
    border-top: 4px solid var(--law497-gold);
    border-radius: 8px;
    box-shadow: var(--law497-shadow);
    transition: .3s ease;
}

.law497-law-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 17px 35px rgba(16,43,78,.11);
}

.law497-law-card h3 {
    color: var(--law497-navy);
    font-size: 20px;
    font-weight: 750;
    margin-bottom: 16px;
}

.law497-law-card h3 i {
    color: var(--law497-gold-dark);
}

.law497-law-card p {
    color: var(--law497-muted);
    font-size: 14px;
    line-height: 1.9;
    margin: 0;
}

/* LIST */

.law497-list {
    padding: 0;
    margin: 25px 0 0;
    list-style: none;
}

.law497-list li {
    position: relative;
    padding: 12px 12px 12px 37px;
    margin-bottom: 9px;
    color: var(--law497-text);
    background: #f7f8fa;
    border-radius: 5px;
    font-size: 14px;
    line-height: 1.65;
}

.law497-list li::before {
    content: "\f00c";
    position: absolute;
    top: 13px;
    left: 13px;
    color: var(--law497-gold-dark);
    font-family: "Font Awesome 6 Free";
    font-weight: 900;
}

/* FAQ */

.law497-faq {
    background: var(--law497-bg);
}

.law497-faq .accordion {
    max-width: 950px;
    margin: auto;
}

.law497-faq .accordion-item {
    margin-bottom: 13px;
    overflow: hidden;
    background: white;
    border: 1px solid var(--law497-border) !important;
    border-radius: 7px !important;
    box-shadow: 0 4px 15px rgba(16,43,78,.035);
}

.law497-faq .accordion-header {
    margin: 0;
}

.law497-faq .accordion-button {
    padding: 21px 25px;
    color: var(--law497-navy);
    background: white;
    font-size: 15px;
    font-weight: 700;
    line-height: 1.6;
    box-shadow: none !important;
}

.law497-faq .accordion-button:not(.collapsed) {
    color: white;
    background: var(--law497-navy);
}

.law497-faq .accordion-button:not(.collapsed)::after {
    filter: brightness(0) invert(1);
}

.law497-faq .accordion-body {
    padding: 22px 25px;
    color: var(--law497-muted);
    background: white;
    font-size: 14px;
    line-height: 1.95;
}

/* CTA */

.law497-cta {
    position: relative;
    overflow: hidden;
    padding: 85px 0;
    background: linear-gradient(120deg,#091d35,#102b4e,#193e68);
}

.law497-cta::before {
    content: "";
    position: absolute;
    top: -200px;
    right: -120px;
    width: 400px;
    height: 400px;
    border: 1px solid rgba(228,199,143,.22);
    border-radius: 50%;
    box-shadow: 0 0 0 40px rgba(228,199,143,.035);
}

.law497-cta-box {
    position: relative;
    z-index: 1;
    max-width: 850px;
    margin: auto;
    text-align: center;
}

.law497-cta .law497-tag {
    color: var(--law497-gold-light);
    background: rgba(189,150,82,.13);
    border-color: rgba(228,199,143,.3);
}

.law497-cta h2 {
    color: white;
    font-size: clamp(28px,3.5vw,40px);
    font-weight: 750;
    line-height: 1.35;
    margin-bottom: 20px;
}

.law497-cta p {
    color: #c6d2e0;
    font-size: 15px;
    line-height: 1.9;
    margin-bottom: 27px;
}

/* DISCLAIMER */

.law497-disclaimer {
    padding: 25px 0;
    background: #07182b;
    border-top: 1px solid rgba(228,199,143,.2);
}

.law497-disclaimer p {
    color: #b7c4d3;
    font-size: 12px;
    line-height: 1.9;
    margin: 0;
}

.law497-disclaimer strong {
    color: var(--law497-gold-light);
}

/* TABLET */

@media (max-width: 991px) {
    .law497-hero {
        padding: 75px 0 85px;
    }

    .law497-hero-card {
        margin: 40px 0 0;
    }

    .law497-section {
        padding: 70px 0;
    }

    .law497-info-strip {
        margin-top: -25px;
    }

    .law497-content-box {
        padding: 30px;
    }
}

/* MOBILE */

@media (max-width: 767px) {
    .law497-hero {
        padding: 65px 0 75px;
    }

    .law497-hero h1 {
        font-size: 33px;
        letter-spacing: -.7px;
    }

    .law497-hero .hero-description {
        font-size: 14px;
    }

    .law497-hero-card {
        padding: 25px 20px;
        margin-top: 30px;
    }

    .law497-section {
        padding: 60px 0;
    }

    .law497-subheading {
        margin-bottom: 35px;
    }

    .law497-heading {
        font-size: 28px;
    }

    .law497-content-box {
        padding: 25px 20px;
    }

    .law497-content-box h3 {
        font-size: 19px;
    }

    .law497-content-box p {
        font-size: 14px;
    }

    .law497-card,
    .law497-judgment-card,
    .law497-law-card {
        padding: 25px 22px;
    }

    .law497-info-box {
        padding: 20px 8px;
    }

    .law497-info-box h4 {
        font-size: 19px;
    }

    .law497-info-box p {
        font-size: 11px;
    }

    .law497-timeline {
        padding-left: 35px;
    }

    .law497-timeline-dot {
        left: -33px;
    }

    .law497-timeline-content {
        padding: 22px 18px;
    }

    .law497-timeline-content h3 {
        font-size: 18px;
    }

    .law497-timeline-content p {
        font-size: 14px;
    }

    .law497-faq .accordion-button {
        padding: 17px 16px;
        font-size: 14px;
    }

    .law497-faq .accordion-body {
        padding: 18px 16px;
        font-size: 13px;
    }

    .law497-cta {
        padding: 65px 15px;
    }

    .law497-cta h2 {
        font-size: 29px;
    }

    .law497-btn {
        width: 100%;
        margin: 6px 0;
    }
}

/* SMALL MOBILE */

@media (max-width: 380px) {
    .law497-hero h1 {
        font-size: 28px;
    }

    .law497-heading {
        font-size: 25px;
    }

    .law497-info-box h4 {
        font-size: 17px;
    }

    .law497-content-box {
        padding: 20px 16px;
    }
}

       </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="law497-hero">
<div class="container law497-container">
<div class="row align-items-center">
<div class="col-lg-7"><span class="hero-label"><i class="fas fa-scale-balanced"></i>Indian Criminal Law &amp; Constitutional Rights </span>
<h1>IPC Section 497: <span>Adultery Law in India</span>, Supreme Court Judgment &amp; Legal Position</h1>
<p class="hero-description">Section 497 of the Indian Penal Code was a former criminal provision dealing with adultery in India. The Supreme Court of India declared it unconstitutional in 2018 in the landmark Joseph Shine judgment. Understand the history of this provision, the constitutional principles behind its removal, its present legal position and the matrimonial implications that may still arise in certain circumstances.</p>
<a href="tel:+919555580458" class="law497-btn"><i class="fas fa-phone-alt me-2"></i>Call for Legal Guidance</a><a href="#law497-faq" class="law497-btn law497-btn-outline"> Explore Legal FAQs </a></div>
<div class="col-lg-5">
<div class="law497-hero-card">
<div class="hero-card-top">
<h3>Section 497 IPC</h3>
<div class="year">1860</div>
<p class="mb-0">Former provision under the Indian Penal Code</p>
</div>
<ul>
<li><i class="fas fa-check-circle"></i>Declared unconstitutional in 2018</li>
<li><i class="fas fa-check-circle"></i>Joseph Shine v. Union of India</li>
<li><i class="fas fa-check-circle"></i>Five-judge Constitution Bench</li>
<li><i class="fas fa-check-circle"></i>Adultery is no longer a criminal offence</li>
<li><i class="fas fa-check-circle"></i>May remain relevant to matrimonial proceedings</li>
</ul>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      QUICK INFORMATION
 ========================================== -->
<section class="law497-info-strip">
<div class="container law497-container">
<div class="row g-3">
<div class="col-lg-3 col-6">
<div class="law497-info-box">
<h4>1860</h4>
<p>Year of IPC enactment</p>
</div>
</div>
<div class="col-lg-3 col-6">
<div class="law497-info-box">
<h4>2018</h4>
<p>Supreme Court judgment</p>
</div>
</div>
<div class="col-lg-3 col-6">
<div class="law497-info-box">
<h4>5 Judges</h4>
<p>Constitution Bench</p>
</div>
</div>
<div class="col-lg-3 col-6">
<div class="law497-info-box">
<h4>Joseph Shine</h4>
<p>Landmark Supreme Court case</p>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 1: INTRODUCTION
 ========================================== -->
<section class="law497-section law497-section-white">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Understanding Section 497</span>
<h2 class="law497-heading">What Was <span>Section 497 IPC</span> and Why Was It Important?</h2>
<p>Section 497 IPC was a legal provision that addressed adultery as a criminal offence under the former Indian Penal Code. Its history, language and enforcement raised important questions about equality, gender discrimination, personal autonomy and the constitutional rights of individuals.</p>
</div>
<div class="law497-content-box">
<h3>Meaning and Background of Section 497 IPC</h3>
<p>The Indian Penal Code, 1860 contained several provisions intended to define criminal offences and prescribe punishments. Section 497 was one such provision. It dealt with a particular form of adultery involving a married woman, subject to the conditions stated in the provision.</p>
<p>Under the former provision, a man could be held criminally liable if he had sexual intercourse with a woman whom he knew, or had reason to believe, was the wife of another man, and the conduct took place without the consent or connivance of that woman's husband. The provision also contained an exception concerning sexual intercourse with a woman where the man had reason to believe that she was not the wife of another man.</p>
<p>The law prescribed imprisonment of either description for a term that could extend to five years, a fine, or both. The woman involved was not punishable as an abettor under the provision.</p>
<div class="law497-highlight">
<p>Important: Section 497 is a former criminal provision. It was declared unconstitutional by the Supreme Court in 2018 and should not be treated as an offence that can currently be prosecuted.</p>
</div>
<h3>Why Did Section 497 Become Controversial?</h3>
<p>The provision attracted constitutional criticism because it treated men and women differently in matters of adultery. Its language largely placed criminal liability on the man while treating the married woman as someone whose husband's consent or involvement was relevant to the legal test.</p>
<p>Critics argued that this approach reflected an outdated understanding of marriage and women's legal status. It raised concerns about whether a married woman was being treated as an independent individual with personal autonomy or as someone whose choices were subject to the control of her husband.</p>
<p>The provision also created questions about equal protection under the law. The absence of equivalent criminal liability for women in comparable circumstances became a central issue in the constitutional challenge that ultimately reached the Supreme Court.</p>
</div>
<div class="row g-4">
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-landmark"></i></div>
<h3>Historical Criminal Provision</h3>
<p>Section 497 was part of the Indian Penal Code enacted in 1860 and remained a criminal provision until the Supreme Court's landmark decision in 2018.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-venus-mars"></i></div>
<h3>Gender-Based Distinction</h3>
<p>The former provision treated men and women differently and made the husband's consent or connivance relevant to the criminal-law framework.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-scale-balanced"></i></div>
<h3>Constitutional Review</h3>
<p>The Supreme Court examined the provision against constitutional principles including equality, dignity, privacy and individual autonomy.</p>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 2: HISTORICAL BACKGROUND
 ========================================== -->
<section class="law497-section law497-section-light">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Historical Background</span>
<h2 class="law497-heading">Evolution of <span>Adultery Law in India</span></h2>
<p>Understanding the historical development of Section 497 helps explain why the provision was introduced, how it was interpreted and why its constitutional validity was eventually challenged.</p>
</div>
<div class="law497-content-box">
<h3>Origin of the Adultery Provision</h3>
<p>Section 497 formed part of the Indian Penal Code, which was enacted during British rule in 1860. The provision reflected the social and legal assumptions of its time, particularly concerning marriage, family relationships and the status of women.</p>
<p>The former law did not treat every instance of an extramarital relationship as a criminal offence. It applied to a specific situation involving a married woman and the conditions described in the statutory language. Its scope was therefore narrower than the general meaning of adultery.</p>
<h3>How the Former Provision Operated</h3>
<p>The statutory framework focused on the conduct of a man who had sexual intercourse with a woman known or believed to be married to another man, without the husband's consent or connivance. The provision did not make the woman criminally punishable as an abettor.</p>
<p>This structure was criticised because it appeared to give the husband a special legal position in relation to his wife's sexual autonomy. It also created an unequal approach to the criminal responsibility of men and women.</p>
<h3>Why Reform Became Necessary</h3>
<p>Over time, constitutional interpretation developed around the importance of equality, individual liberty, dignity and privacy. These principles encouraged closer examination of laws that relied on gender stereotypes or treated individuals unequally.</p>
<p>The challenge to Section 497 brought these questions before the Supreme Court. The case required the Court to consider whether a criminal law based on such distinctions could remain consistent with the Constitution of India.</p>
<div class="law497-highlight">
<p>The Joseph Shine case became a significant milestone in the development of constitutional law because it addressed the relationship between personal autonomy, equality and the institution of marriage.</p>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 3: CONSTITUTIONAL CHALLENGE
 ========================================== -->
<section class="law497-section law497-section-white">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Constitutional Law</span>
<h2 class="law497-heading">Constitutional Issues Related to <span>Section 497 IPC</span></h2>
<p>The constitutional challenge to Section 497 involved important questions about equal treatment, gender discrimination, dignity and personal liberty under the Constitution of India.</p>
</div>
<div class="row g-4">
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-equals"></i></div>
<h3>Article 14 &ndash; Equality Before Law</h3>
<p>Article 14 guarantees equality before the law and equal protection of the laws. The challenge questioned whether Section 497 created an unreasonable gender-based distinction by imposing criminal liability on men while excluding women from comparable liability.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-venus"></i></div>
<h3>Article 15 &ndash; Prohibition of Discrimination</h3>
<p>Article 15 addresses discrimination on specified grounds, including sex. The challenge examined whether the gender-based structure of the former adultery provision was constitutionally justified or reflected discriminatory assumptions.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-user-shield"></i></div>
<h3>Article 21 &ndash; Life and Personal Liberty</h3>
<p>Article 21 protects life and personal liberty. The Court considered principles of dignity, privacy and individual autonomy while examining the effect of the former provision on personal relationships.</p>
</div>
</div>
</div>
<div class="law497-content-box mt-4">
<h3>Equality and Equal Legal Status</h3>
<p>Equality under the Constitution requires the State to justify legal distinctions that affect individuals. A criminal provision that imposes different consequences based on gender must be examined in light of constitutional standards.</p>
<p>In the context of Section 497, the issue was not merely whether adultery was socially acceptable. The constitutional question concerned whether the State could criminalise a particular relationship through a framework that treated adults differently on the basis of gender and marital status.</p>
<h3>Personal Autonomy and Privacy</h3>
<p>Personal autonomy refers to an individual's ability to make important decisions concerning their own life. Privacy protects personal choices and intimate aspects of human relationships from unjustified State interference.</p>
<p>The constitutional challenge raised the question of whether criminal law should regulate consensual relationships between adults in the manner contemplated by Section 497. The Supreme Court's reasoning recognised the importance of individual dignity and autonomy.</p>
<h3>Marriage and Individual Identity</h3>
<p>Marriage is a legally recognised relationship with rights and responsibilities. However, the constitutional identity of a married person does not disappear upon marriage. The legal framework must respect the dignity and independent status of both spouses.</p>
<p>The decision in Joseph Shine clarified that the criminal-law approach adopted by Section 497 could not be sustained under the constitutional framework.</p>
</div>
</div>
</section>
<!-- =========================================
      SECTION 4: JOSEPH SHINE JUDGMENT
 ========================================== -->
<section class="law497-section law497-section-rose">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Landmark Supreme Court Case</span>
<h2 class="law497-heading">Joseph Shine v. Union of India: <span>Supreme Court Judgment of 2018</span></h2>
<p>The Supreme Court's decision in Joseph Shine v. Union of India changed the legal position of adultery under Indian criminal law and became an important constitutional precedent.</p>
</div>
<div class="law497-content-box">
<h3>Background of the Joseph Shine Case</h3>
<p>Joseph Shine challenged the constitutional validity of Section 497 of the Indian Penal Code. The petition questioned the gender-based structure of the provision and argued that it violated constitutional guarantees of equality and personal liberty.</p>
<p>The matter was heard by a five-judge Constitution Bench of the Supreme Court of India. The Court examined the statutory language, the historical understanding of marriage and the constitutional principles relevant to individual rights.</p>
<h3>Supreme Court Decision</h3>
<p>On 27 September 2018, the Supreme Court unanimously struck down Section 497 IPC as unconstitutional. The Court held that the provision could not be sustained because its approach was inconsistent with constitutional principles of equality, dignity and personal autonomy.</p>
<p>The Court also examined the related procedural provision, Section 198(2) of the Code of Criminal Procedure, to the extent that it supported prosecution for the offence under Section 497.</p>
<h3>Why the Judgment Was Significant</h3>
<p>The judgment removed adultery from the category of criminal offences under Section 497. It recognised that criminal law should not enforce a gender-based framework that undermines constitutional values.</p>
<p>The decision did not declare that adultery has no relevance in every area of law. It distinguished criminal punishment from the consequences that may arise in matrimonial proceedings under applicable personal laws.</p>
</div>
<div class="law497-timeline">
<div class="law497-timeline-item">
<div class="law497-timeline-dot"></div>
<div class="law497-timeline-content"><span class="timeline-date">1860</span>
<h3>Indian Penal Code Enacted</h3>
<p>The Indian Penal Code was enacted and included Section 497, which dealt with a specific form of adultery as a criminal offence.</p>
</div>
</div>
<div class="law497-timeline-item">
<div class="law497-timeline-dot"></div>
<div class="law497-timeline-content"><span class="timeline-date">Constitutional Challenge</span>
<h3>Validity of Section 497 Questioned</h3>
<p>Joseph Shine challenged the provision, raising questions about gender equality, personal liberty and the constitutional validity of criminalising adultery.</p>
</div>
</div>
<div class="law497-timeline-item">
<div class="law497-timeline-dot"></div>
<div class="law497-timeline-content"><span class="timeline-date">27 September 2018</span>
<h3>Supreme Court Strikes Down Section 497</h3>
<p>A five-judge Constitution Bench unanimously declared Section 497 IPC unconstitutional in Joseph Shine v. Union of India.</p>
</div>
</div>
<div class="law497-timeline-item">
<div class="law497-timeline-dot"></div>
<div class="law497-timeline-content"><span class="timeline-date">1 July 2024</span>
<h3>Bharatiya Nyaya Sanhita Comes Into Force</h3>
<p>The Bharatiya Nyaya Sanhita, 2023 replaced the Indian Penal Code for offences committed on or after its commencement, subject to applicable transitional and savings provisions.</p>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 5: COURT'S KEY REASONS
 ========================================== -->
<section class="law497-section law497-judgment">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Important Legal Principles</span>
<h2 class="law497-heading">Key Constitutional Principles Behind the <span>2018 Judgment</span></h2>
<p>The Joseph Shine judgment addressed several important constitutional values. These principles continue to be relevant in discussions about personal liberty and equality.</p>
</div>
<div class="row g-4">
<div class="col-lg-4 col-md-6">
<div class="law497-judgment-card">
<h3>01. Gender Equality</h3>
<p>The judgment rejected the unequal criminal-law treatment created by the former provision. It emphasised that legal rights and responsibilities should not be based on outdated gender stereotypes.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-judgment-card">
<h3>02. Individual Dignity</h3>
<p>The decision recognised that every individual has dignity and an independent legal identity. A spouse cannot be treated as property or as someone whose autonomy is controlled by another person.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-judgment-card">
<h3>03. Personal Autonomy</h3>
<p>The judgment considered the importance of personal choice and autonomy in intimate relationships between consenting adults.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-judgment-card">
<h3>04. Constitutional Morality</h3>
<p>The decision examined whether the former criminal provision was consistent with constitutional values rather than relying only on traditional social expectations.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-judgment-card">
<h3>05. Privacy and Liberty</h3>
<p>The judgment considered the constitutional importance of privacy and personal liberty in relation to consensual adult relationships.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-judgment-card">
<h3>06. Limits of Criminal Law</h3>
<p>The decision clarified that a matrimonial or moral issue does not automatically have to be treated as a criminal offence.</p>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 6: CURRENT LEGAL POSITION
 ========================================== -->
<section class="law497-section law497-section-white">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Current Indian Law</span>
<h2 class="law497-heading">What Is the <span>Current Legal Position</span> of Adultery in India?</h2>
<p>After the Joseph Shine judgment and the commencement of the Bharatiya Nyaya Sanhita, understanding the distinction between criminal law and matrimonial law is important.</p>
</div>
<div class="law497-content-box">
<h3>Adultery Is No Longer a Criminal Offence Under Section 497</h3>
<p>Section 497 IPC was declared unconstitutional on 27 September 2018. Therefore, a person cannot be prosecuted under the former Section 497 for adultery. The decision removed the criminal offence created by that provision.</p>
<h3>Position Under the Bharatiya Nyaya Sanhita, 2023</h3>
<p>The Bharatiya Nyaya Sanhita, 2023 (BNS) came into force on 1 July 2024 and replaced the Indian Penal Code for offences committed after its commencement, subject to the applicable transitional provisions. The BNS does not create a corresponding general offence of adultery.</p>
<p>The absence of an adultery offence in the BNS is consistent with the Supreme Court's decision in Joseph Shine. However, conduct connected with a relationship may still need separate legal assessment if it involves an independently recognised offence or another legally actionable issue.</p>
<h3>Can Adultery Be a Ground for Divorce?</h3>
<p>Yes. Although adultery is no longer a criminal offence, it may still be relevant to matrimonial proceedings. For example, under Section 13(1)(i) of the Hindu Marriage Act, 1955, a spouse may seek divorce on the ground that the other spouse has, after the solemnisation of the marriage, had voluntary sexual intercourse with a person other than their spouse.</p>
<p>The applicable matrimonial law, the facts of the case and the evidence available will determine how such a claim is considered by the competent court. Different personal laws may contain different provisions and requirements.</p>
<div class="law497-highlight">
<p>Important distinction: Decriminalisation means adultery is not punishable as an offence under the former Section 497. It does not mean that adultery can never have consequences in matrimonial or civil proceedings.</p>
</div>
</div>
<div class="row g-4">
<div class="col-lg-6">
<div class="law497-law-card">
<h3><i class="fas fa-gavel me-2"></i>Criminal Law Position</h3>
<p>Adultery is not an offence under former Section 497 IPC after the Joseph Shine judgment. The BNS, 2023 does not introduce a corresponding general adultery offence.</p>
</div>
</div>
<div class="col-lg-6">
<div class="law497-law-card">
<h3><i class="fas fa-ring me-2"></i>Matrimonial Law Position</h3>
<p>Adultery may remain relevant as a ground for divorce under applicable matrimonial legislation, subject to the legal requirements and evidence in the particular case.</p>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 7: MATRIMONIAL CONSEQUENCES
 ========================================== -->
<section class="law497-section law497-section-light">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Matrimonial Legal Matters</span>
<h2 class="law497-heading">Matrimonial Consequences of <span>Adultery in India</span></h2>
<p>Even though adultery is no longer a criminal offence, it can still be relevant to disputes between spouses. Understanding the applicable matrimonial law can help individuals make informed legal decisions.</p>
</div>
<div class="law497-content-box">
<h3>1. Divorce Proceedings</h3>
<p>Under certain matrimonial laws, adultery can be a ground for divorce. A spouse may approach the appropriate family court and seek relief in accordance with the applicable statute.</p>
<p>In cases governed by the Hindu Marriage Act, Section 13(1)(i) recognises voluntary sexual intercourse with a person other than the spouse after marriage as a ground for divorce. The court examines the pleadings, evidence and legal requirements before deciding the matter.</p>
<h3>2. Judicial Separation</h3>
<p>Depending on the applicable matrimonial statute, a spouse may seek judicial separation on a recognised ground. Judicial separation is different from divorce because it does not itself dissolve the marriage.</p>
<p>The availability and legal requirements of this remedy depend on the personal law applicable to the parties and the facts of the dispute.</p>
<h3>3. Child Custody and Welfare</h3>
<p>Matrimonial disputes may also involve questions concerning the care, custody and upbringing of children. Courts generally focus on the welfare and best interests of the child while deciding custody-related issues.</p>
<p>An allegation of adultery does not automatically determine custody. The court considers the relevant circumstances, evidence and the child's welfare under the applicable law.</p>
<h3>4. Maintenance and Financial Relief</h3>
<p>Maintenance and financial relief are governed by the relevant matrimonial and maintenance laws. The outcome may depend on the statutory requirements, financial circumstances and other facts of the case.</p>
<p>An allegation of adultery should not be assumed to automatically remove or establish a person's right to maintenance. The specific legal provision and evidence must be examined.</p>
<h3>5. Evidence in Matrimonial Proceedings</h3>
<p>Evidence can play an important role in matrimonial disputes. Courts evaluate material placed before them according to the applicable rules of evidence and procedural law.</p>
<p>Individuals should avoid obtaining evidence through unlawful access to private accounts, devices or communications. Legal advice can help determine what material may be lawfully collected and presented before a court.</p>
</div>
<div class="row g-4">
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-file-contract"></i></div>
<h3>Divorce Petition</h3>
<p>Understanding the applicable grounds, preparing legal pleadings and presenting relevant material before the family court.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-people-roof"></i></div>
<h3>Family Court Matters</h3>
<p>Guidance regarding matrimonial disputes, judicial separation, child welfare and related family-law proceedings.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-folder-open"></i></div>
<h3>Legal Documentation</h3>
<p>Assistance in understanding relevant documents, preparing case-related information and organising lawful evidence.</p>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 8: LEGAL RIGHTS AND REMEDIES
 ========================================== -->
<section class="law497-section law497-section-white">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Rights and Legal Guidance</span>
<h2 class="law497-heading">Legal Rights and Remedies in <span>Matrimonial Disputes</span></h2>
<p>Individuals facing relationship-related legal disputes should understand their rights, the applicable legal process and the importance of obtaining appropriate legal guidance.</p>
</div>
<div class="law497-content-box">
<h3>Understand the Difference Between an Allegation and a Legal Finding</h3>
<p>An allegation of adultery does not automatically establish that adultery has legally occurred. A party making a claim in matrimonial proceedings must satisfy the relevant legal requirements. Courts consider the facts, evidence and applicable law before reaching a decision.</p>
<h3>Right to Legal Representation</h3>
<p>Parties involved in family court proceedings can seek legal representation and guidance regarding the procedure, documentation and remedies available under the relevant law.</p>
<h3>Protection of Privacy</h3>
<p>Matrimonial disputes may involve sensitive personal information. Parties should be careful while sharing private communications, photographs, financial records and other personal material. Any evidence must be handled in accordance with applicable legal requirements.</p>
<h3>Importance of Proper Legal Documentation</h3>
<p>A well-prepared case generally requires clear information about the marriage, relevant events, supporting documents and the relief being requested. Maintaining accurate records can help a lawyer assess the legal position and identify the appropriate course of action.</p>
<h3>Choosing the Appropriate Legal Remedy</h3>
<p>Every matrimonial dispute is different. Depending on the facts, the parties may need advice concerning divorce, judicial separation, maintenance, custody, mediation or other remedies recognised by law. A legal professional can assess which remedy is appropriate.</p>
<ul class="law497-list">
<li>Understand the applicable personal and matrimonial law.</li>
<li>Keep relevant marriage and case-related documents organised.</li>
<li>Do not rely on assumptions about criminal liability under former Section 497.</li>
<li>Obtain legal advice before filing a matrimonial petition.</li>
<li>Use lawful methods to collect and preserve relevant evidence.</li>
<li>Consider appropriate settlement or mediation options where suitable.</li>
</ul>
</div>
</div>
</section>
<!-- =========================================
      SECTION 9: LEGAL SERVICES
 ========================================== -->
<section class="law497-section law497-section-rose">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Legal Support</span>
<h2 class="law497-heading">Legal Assistance for <span>Adultery-Related Matrimonial Matters</span></h2>
<p>Legal issues involving adultery may require careful consideration of family law, documentation, court procedures and individual circumstances. Professional legal guidance can help individuals understand their options.</p>
</div>
<div class="row g-4">
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-user-tie"></i></div>
<h3>Matrimonial Legal Consultation</h3>
<p>Understand the legal position of adultery, relevant matrimonial provisions and possible remedies based on the facts of your matter.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-file-signature"></i></div>
<h3>Divorce and Separation Matters</h3>
<p>Guidance regarding divorce petitions, judicial separation and related family court procedures under applicable matrimonial laws.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-child"></i></div>
<h3>Child Custody Matters</h3>
<p>Understand the legal framework concerning child custody, parenting arrangements and the welfare of children during matrimonial disputes.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-hand-holding-dollar"></i></div>
<h3>Maintenance and Financial Relief</h3>
<p>Guidance regarding maintenance claims and financial remedies available under the relevant matrimonial and maintenance laws.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-comments"></i></div>
<h3>Mediation and Settlement</h3>
<p>Explore appropriate dispute-resolution options and understand the role of mediation and settlement in family-related matters.</p>
</div>
</div>
<div class="col-lg-4 col-md-6">
<div class="law497-card">
<div class="law497-icon"><i class="fas fa-scale-balanced"></i></div>
<h3>Family Court Representation</h3>
<p>Understand court procedures, case preparation, documentation and representation options in appropriate matrimonial proceedings.</p>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 10: FAQ
 ========================================== -->
<section id="law497-faq" class="law497-section law497-section-white law497-faq">
<div class="container law497-container">
<div class="law497-subheading"><span class="law497-tag">Frequently Asked Questions</span>
<h2 class="law497-heading">FAQs About <span>IPC Section 497 and Adultery Law in India</span></h2>
<p>Find answers to common questions about the former Section 497 IPC, the Joseph Shine judgment, the current legal position and matrimonial consequences of adultery in India.</p>
</div>
<div id="law497Accordion" class="accordion">
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q1"><button type="button" class="accordion-button" data-bs-toggle="collapse" data-bs-target="#law497A1" aria-expanded="true" aria-controls="law497A1"> 1. What was Section 497 IPC? </button></h3>
<div id="law497A1" class="accordion-collapse collapse show" data-bs-parent="#law497Accordion" aria-labelledby="law497Q1">
<div class="accordion-body">Section 497 of the former Indian Penal Code dealt with a specific form of adultery involving a married woman. It provided for criminal punishment of a man who had sexual intercourse with a woman he knew or had reason to believe was married to another man, without the husband's consent or connivance, subject to the statutory conditions. The provision was declared unconstitutional by the Supreme Court in 2018.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q2"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A2" aria-expanded="false" aria-controls="law497A2"> 2. Is Section 497 IPC still applicable in India? </button></h3>
<div id="law497A2" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q2">
<div class="accordion-body">No. The Supreme Court declared Section 497 IPC unconstitutional on 27 September 2018 in Joseph Shine v. Union of India. It is no longer a valid criminal offence provision that can be used to prosecute a person for adultery.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q3"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A3" aria-expanded="false" aria-controls="law497A3"> 3. Which Supreme Court judgment decriminalised adultery in India? </button></h3>
<div id="law497A3" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q3">
<div class="accordion-body">The landmark judgment is Joseph Shine v. Union of India, decided on 27 September 2018. A five-judge Constitution Bench of the Supreme Court unanimously struck down Section 497 IPC as unconstitutional.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q4"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A4" aria-expanded="false" aria-controls="law497A4"> 4. Can a person be arrested for adultery in India? </button></h3>
<div id="law497A4" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q4">
<div class="accordion-body">A person cannot be arrested or prosecuted merely for adultery under the former Section 497 IPC because the provision was struck down. However, if the facts involve a separate independently recognised offence, that conduct must be assessed under the relevant law.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q5"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A5" aria-expanded="false" aria-controls="law497A5"> 5. Is adultery a criminal offence under the Bharatiya Nyaya Sanhita, 2023? </button></h3>
<div id="law497A5" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q5">
<div class="accordion-body">The Bharatiya Nyaya Sanhita, 2023 does not create a corresponding general criminal offence of adultery. It came into force on 1 July 2024 and replaced the IPC for offences committed after commencement, subject to applicable transitional provisions.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q6"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A6" aria-expanded="false" aria-controls="law497A6"> 6. Can adultery be a ground for divorce in India? </button></h3>
<div id="law497A6" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q6">
<div class="accordion-body">Yes. Adultery may be a ground for divorce under applicable matrimonial law. For example, Section 13(1)(i) of the Hindu Marriage Act, 1955 provides a ground for divorce where a spouse has, after marriage, had voluntary sexual intercourse with a person other than their spouse. The applicable law and evidence must be considered in each case.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q7"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A7" aria-expanded="false" aria-controls="law497A7"> 7. What was the punishment under former Section 497 IPC? </button></h3>
<div id="law497A7" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q7">
<div class="accordion-body">The former provision prescribed imprisonment of either description for a term that could extend to five years, a fine, or both. This was the historical punishment under the provision before it was declared unconstitutional in 2018.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q8"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A8" aria-expanded="false" aria-controls="law497A8"> 8. Did Section 497 IPC punish both men and women? </button></h3>
<div id="law497A8" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q8">
<div class="accordion-body">No. The former provision primarily imposed criminal liability on the man who met the statutory conditions. It also stated that the woman involved would not be punishable as an abettor. This unequal structure was among the issues examined by the Supreme Court.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q9"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A9" aria-expanded="false" aria-controls="law497A9"> 9. Can adultery affect child custody proceedings? </button></h3>
<div id="law497A9" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q9">
<div class="accordion-body">An allegation of adultery does not automatically determine child custody. Courts generally consider the welfare and best interests of the child, together with the relevant circumstances and applicable law, while deciding custody-related matters.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q10"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A10" aria-expanded="false" aria-controls="law497A10"> 10. Can adultery affect maintenance proceedings? </button></h3>
<div id="law497A10" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q10">
<div class="accordion-body">Maintenance depends on the specific statutory provision and facts of the case. An allegation of adultery does not automatically determine a maintenance claim. The court considers the applicable law, evidence and relevant circumstances.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q11"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A11" aria-expanded="false" aria-controls="law497A11"> 11. What is the difference between criminal adultery and matrimonial adultery? </button></h3>
<div id="law497A11" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q11">
<div class="accordion-body">Criminal adultery referred to conduct punishable under former Section 497 IPC, which was struck down in 2018. Matrimonial adultery refers to conduct that may be considered under applicable family or matrimonial law, including as a ground for divorce in certain circumstances. The two have different legal purposes and consequences.</div>
</div>
</div>
<div class="accordion-item">
<h3 class="accordion-header" id="law497Q12"><button type="button" class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#law497A12" aria-expanded="false" aria-controls="law497A12"> 12. Where can I seek legal guidance regarding an adultery-related matrimonial dispute? </button></h3>
<div id="law497A12" class="accordion-collapse collapse" data-bs-parent="#law497Accordion" aria-labelledby="law497Q12">
<div class="accordion-body">You can consult a matrimonial or family-law advocate to understand the applicable personal law, available legal remedies, documentation requirements and court procedures. The appropriate advice depends on the facts and circumstances of your case.</div>
</div>
</div>
</div>
</div>
</section>
<!-- =========================================
      SECTION 11: CONSULTATION CTA
 ========================================== -->
<section class="law497-cta">
<div class="container law497-container">
<div class="law497-cta-box"><span class="law497-tag"> Legal Consultation </span>
<h2>Need Guidance on an Adultery-Related Matrimonial Matter?</h2>
<p>Understanding the difference between criminal law and matrimonial law is important when dealing with relationship-related legal disputes. Get appropriate legal guidance to understand your rights, applicable legal provisions, documentation and available remedies.</p>
<a href="tel:+919555580458" class="law497-btn"><i class="fas fa-phone-alt me-2"></i>Call 9555580458</a><a href="https://wa.me/919555580458?text=Hello%2C%20I%20need%20legal%20guidance%20regarding%20a%20matrimonial%20matter." target="_blank" rel="noopener" class="law497-btn law497-btn-outline"><i class="fab fa-whatsapp me-2"></i>WhatsApp Consultation</a></div>
</div>
</section>
<!-- =========================================
      LEGAL DISCLAIMER
 ========================================== -->
<section class="law497-disclaimer">
<div class="container law497-container">
<p><strong>Legal Disclaimer:</strong> This page is intended for general informational and educational purposes only. It does not constitute legal advice, create an advocate-client relationship or replace professional consultation. The legal position may depend on the facts, applicable personal law, statutory provisions and judicial decisions relevant to a particular matter. Please consult a qualified legal professional for advice specific to your circumstances.</p>
</div>
</section>
</asp:Content>