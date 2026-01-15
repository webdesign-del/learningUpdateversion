<footer class="footer-area position-relative">
    <!-- Disclaimer Strip -->
    <div class="footer-disclaimer">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <p class="text-center text-white mb-0 py-2">
                        As per ICMR and PCPNDT Guidelines No Pre Natal Sex Determination is done at India IVF Clinic As per ICMR and PCPNDT Guideline
                    </p>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Footer Content -->
    <div class="footer-main-content">
        <div class="container-fluid px-5">
            <div class="row footer-top-part py-5">
                <!-- About Us Column -->
                <div class="col-12 col-sm-6 col-md-6 col-lg-3">
                    <div class="footer-widget">
                        <h6 class="footer-widget-title text-capitalize">About Us</h6>
                        <div class="footer-links">
                            <ul>
                                <li><a href="https://www.indiaivf.in/about-us">About India IVF Fertility</a></li>
                                <li><a href="https://www.indiaivf.in/dr-richika-sahay-shukla/">IVF Specialists</a></li>
                                <li><a href="https://www.indiaivf.in/meet-our-founder/">Board of Directors</a></li>
                                <li><a href="https://www.indiaivf.in/media-newspaper/">Research & Publications</a></li>
                                <li><a href="https://www.indiaivf.in/terms-conditions/">Patient Privacy Statement and Policy</a></li>
                                <li><a href="https://www.indiaivf.in/cancellation-and-refund/">Online Payment Privacy Policy</a></li>
                                <li><a href="https://www.indiaivf.in/annual-returns/">Annual Report</a></li>
                            </ul>
                        </div>

                        <h6 class="footer-widget-title mt-4 text-capitalize">Legal</h6>
                        <div class="footer-links">
                            <ul>
                                <li><a href="https://www.indiaivf.in/nclt-order/">NCLT Order</a></li>
                                <li><a href ="{{ route('privacy-policy') }}">Privacy Policy.</a></li>
                                <li><a href ="{{ route('terms-conditions') }}">Terms & Conditions.</a></li>
                            </ul>
                        </div>
                    </div>
                </div>

                <!-- Treatments Column -->
                <div class="col-12 col-sm-6 col-md-6 col-lg-3">
                    <div class="footer-widget">
                        <h6 class="footer-widget-title text-capitalize">Treatments</h6>
                        <div class="footer-links">
                            <ul>
                                <li><a href="https://www.indiaivf.in/fertility-tests-female">Female Infertility Treatment</a></li>
                                <li><a href="https://www.indiaivf.in/diagnostic-tests-males">Andrology Treatment</a></li>
                                <li><a href="https://www.indiaivf.in/iui-treatment-in-india">IUI Treatment</a></li>
                                <li><a href="https://www.indiaivf.in/ivf-treatment-in-india">IVF Treatment</a></li>
                                <li><a href="https://www.indiaivf.in/icsi-treatment/">ICSI Treatment</a></li>
                                <li><a href="https://www.indiaivf.in/egg-freezing/">Vitrification - Egg, Embryo, Sperm Freezing</a></li>
                                <li><a href="https://www.indiaivf.in/pgd-testing">Preimplantation Genetic Testing (PGT)</a></li>
                                <li><a href="https://www.indiaivf.in/fertility-workup">Infertility Counselling</a></li>
                                <li><a href="https://www.indiaivf.in/embryo-freezing">Donation Program - Embryo / Egg / Sperm</a></li>
                            </ul>
                        </div>
                    </div>
                </div>

                <!-- News & Join Column -->
                <div class="col-12 col-sm-6 col-md-6 col-lg-2">
                    <div class="footer-widget">
                        <h6 class="footer-widget-title text-capitalize">News</h6>
                        <div class="footer-links">
                            <ul>
                                <li><a href="https://www.indiaivf.in/media-newspaper">IndiaIVF in the News</a></li>
                                <li><a href="https://www.indiaivf.in/awards-appreciation">Awards & Honors</a></li>
                                <li><a href="https://www.indiaivf.in/media-newspaper">Media Contact</a></li>
                            </ul>
                        </div>

                        <h6 class="footer-widget-title mt-4 text-capitalize">Join IndiaIVF</h6>
                        <div class="footer-links">
                            <ul>
                                <li><a href="https://www.indiaivf.in/career-with-us">Careers</a></li>
                                <li><a href="https://www.indiaivf.in/ivf-training-programme-for-doctors">For Doctors and Embryologists</a></li>
                            </ul>
                        </div>
                    </div>
                </div>

                <!-- Contact Us & Patient Resources Column -->
                <div class="col-12 col-sm-6 col-md-6 col-lg-2">
                    <div class="footer-widget">
                        <h6 class="footer-widget-title text-capitalize">Contact Us</h6>
                        <div class="footer-links">
                            <ul>
                                <li><a href="https://www.indiaivf.in/contact">Contact Us</a></li>
                                <li><a href="https://www.indiaivf.in/international-ivf-patient-program/">International Patients</a></li>
                            </ul>
                        </div>

                        <h6 class="footer-widget-title mt-4 text-capitalize">Patient Resources</h6>
                        <div class="footer-links">
                            <ul>
                                <li><a href="{{ route('faq') }}">FAQs</a></li>
                                <li><a href="{{route('support-ticket-faq')}}">Support</a></li>
                                <li><a href="{{ route('blogs') }}">Blog</a></li>
                                <li><a href="https://www.indiaivf.in/testimonials-reviews">Patient Reviews</a></li>
                                <li><a href="https://www.indiaivf.in/testimonials-reviews">Patient Testimonials</a></li>
                            </ul>
                        </div>
                    </div>
                </div>

                <!-- Contact Info & Social Media Column -->
                <div class="col-12 col-sm-6 col-md-6 col-lg-2">
                    <div class="footer-widget">
                        <h6 class="footer-widget-title text-capitalize">Contact</h6>

                        <!-- Social Media Icons -->
                        <div class="footer-social mb-4">
                            <ul class="d-flex align-items-center">

                                @if (get_option('facebook_url'))
                                    <li><a href="{{ get_option('facebook_url') }}" class="social-icon">
                                        <span class="iconify" data-icon="ant-design:facebook-filled"></span>
                                    </a></li>
                                @endif
                                @if (get_option('instagram_url'))
                                    <li><a href="{{ get_option('instagram_url') }}" class="social-icon">
                                        <span class="iconify" data-icon="mdi:instagram"></span>
                                    </a></li>
                                @endif
                                <li><a href="https://www.youtube.com/indiaivfclinic" class="social-icon">
                                    <span class="iconify" data-icon="mdi:youtube"></span>
                                </a></li>
                                @if (get_option('linkedin_url'))
                                    <li><a href="{{ get_option('linkedin_url') }}" class="social-icon">
                                        <span class="iconify" data-icon="ant-design:linkedin-filled"></span>
                                    </a></li>
                                @endif
                            </ul>
                        </div>

                        <!-- Contact Details -->
                        <div class="footer-contact-info">
                            <ul>
                                <li>
                                    <span class="iconify" data-icon="fluent-emoji-high-contrast:telephone-receiver"></span>
                                    <a href="tel:{{ get_option('app_contact_number') }}">{{ get_option('app_contact_number') }}</a>
                                </li>
                                <li>
                                    <span class="iconify" data-icon="ic:round-email"></span>
                                    <a href="mailto:{{ get_option('app_email') }}">{{ get_option('app_email') }}</a>
                                </li>
                                <li>
                                    <span class="iconify" data-icon="carbon:location-filled"></span>
                                    <span>{{ get_option('app_location') }}</span>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bottom Bar -->
    <div class="footer-bottom-bar">
        <div class="container">
            <div class="row align-items-center py-3">
                <div class="col-12 col-md-6">
                    <div class="copyright-text">
                        <p class="text-white mb-0">{{ __(get_option('app_copyright')) }}</p>
                    </div>
                </div>
                <div class="col-12 col-md-6">
                    <div class="footer-bottom-links text-md-end">
                        <ul class="d-flex justify-content-md-end">
                            <li><a href="{{ route('privacy-policy') }}">Privacy Policy</a></li>
                            <li class="mx-2">|</li>
                            <li><a href="{{ route('cookie-policy') }}">Cookie Policy</a></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Floating WhatsApp Button -->
    <div class="floating-whatsapp">
        <a href="https://wa.me/{{ get_option('app_contact_number') }}" target="_blank" class="whatsapp-btn">
            <span class="iconify" data-icon="logos:whatsapp-icon"></span>
        </a>
    </div>
</footer>

<style>
/* Footer Styles */
.footer-area {
    background: linear-gradient(135deg, #d45276 0%, #3e73b9 100%) !important; 
    /* background: #2F327D !important; */
    color: #fff !important;
    position: relative;
}

/* Disclaimer Strip */
.footer-disclaimer {
    background: rgba(255, 255, 255, 0.1);
    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
}

.footer-disclaimer p {
    font-size: 14px;
    line-height: 1.4;
}

/* Footer Widget Styles */
.footer-widget {
    margin-bottom: 30px;
}

.footer-widget-title {
    color: #fff !important;
    font-weight: 700;
    font-size: 18px;
    margin-bottom: 20px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.footer-links ul {
    list-style: none !important;
    padding: 0 !important;
    margin: 0 !important;
}

.footer-links ul li {
    /* margin-bottom: -5px !important; */
}

.footer-links ul li a {
    color: #fff !important;
    text-decoration: none !important;
    font-size: 16px !important;
    line-height: 21.6px !important
    transition: all 0.3s ease !important;
}

.footer-links ul li a:hover {
    color: #fff !important;
    opacity: 1;
    text-decoration: underline;
}

/* Social Media Icons */
.footer-social ul {
    list-style: none !important;
    padding: 0 !important;
    margin: 0 !important;
    gap: 2px !important;
}

.footer-social ul li {
    margin: 0 !important;
}

.social-icon {
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
    width: 40px !important;
    height: 40px !important;
    background: rgba(255, 255, 255, 0.1) !important;
    border-radius: 50% !important;
    transition: all 0.3s ease !important;
    text-decoration: none !important;
}

.social-icon:hover {
    background: rgba(255, 255, 255, 0.2) !important;
    transform: translateY(-2px) !important;
}

.social-icon .iconify {
    color: #fff !important;
    font-size: 20px !important;
}

/* Contact Info */
.footer-contact-info ul {
    list-style: none !important;
    padding: 0 !important;
    margin: 0 !important;
}

.footer-contact-info ul li {
    display: flex !important;
    align-items: flex-start !important;
    margin-bottom: 15px !important;
    color: #fff !important;
    font-size: 14px !important;
    line-height: 1.4 !important;
}

.footer-contact-info ul li .iconify {
    color: #fff !important;
    font-size: 18px !important;
    margin-right: 10px !important;
    margin-top: 2px !important;
    flex-shrink: 0 !important;
}

.footer-contact-info ul li a {
    color: #fff !important;
    text-decoration: none !important;
    transition: all 0.3s ease !important;
}

.footer-contact-info ul li a:hover {
    color: #fff !important;
    text-decoration: underline !important;
}

/* Bottom Bar */
.footer-bottom-bar {
    background: rgba(0, 0, 0, 0.2) !important;
    border-top: 1px solid rgba(255, 255, 255, 0.1) !important;
}

.copyright-text p {
    font-size: 14px !important;
    margin: 0 !important;
}

.footer-bottom-links ul {
    list-style: none !important;
    padding: 0 !important;
    margin: 0 !important;
    gap: 10px !important;
}

.footer-bottom-links ul li {
    margin: 0 !important;
}

.footer-bottom-links ul li a {
    color: #fff !important;
    text-decoration: none !important;
    font-size: 14px !important;
    transition: all 0.3s ease !important;
}

.footer-bottom-links ul li a:hover {
    color: #fff !important;
    text-decoration: underline !important;
}

.footer-bottom-links ul li:not(:last-child) {
    margin-right: 10px !important;
}

/* Floating WhatsApp Button */
.floating-whatsapp {
    position: fixed;
    bottom: 30px;
    left: 30px;
    z-index: 1000;
}

.whatsapp-btn {
    display: flex !important;
    align-items: center !important;
    justify-content: center !important;
    width: 60px !important;
    height: 60px !important;
    background: #25D366 !important;
    border-radius: 50% !important;
    box-shadow: 0 4px 12px rgba(37, 211, 102, 0.4) !important;
    transition: all 0.3s ease !important;
    text-decoration: none !important;
}

.whatsapp-btn:hover {
    transform: scale(1.1) !important;
    box-shadow: 0 6px 20px rgba(37, 211, 102, 0.6) !important;
}
.whatsapp-btn .iconify {
    color: #fff !important;
    font-size: 30px !important;
}

/* Responsive Design */
@media (max-width: 768px) {
    .footer-widget-title {
        font-size: 16px !important;
        margin-bottom: 15px !important;
    }

    .footer-links ul li a {
        font-size: 13px !important  ;
    }

    .footer-contact-info ul li {
        font-size: 13px !important;
    }

    .copyright-text p {
        font-size: 12px !important;
        text-align: center !important;
    }

    .footer-bottom-links {
        text-align: center !important;
        margin-top: 10px !important;
    }

    .footer-bottom-links ul {
        justify-content: center !important;
    }

    .floating-whatsapp {
        bottom: 20px !important;
        left: 20px !important;
    }

    .whatsapp-btn {
        width: 50px !important;
        height: 50px !important;
    }

    .whatsapp-btn .iconify {
        font-size: 25px !important;
    }
}

@media (max-width: 576px) {
    .footer-top-part {
        padding: 30px 0 !important;
    }

    .footer-widget {
        margin-bottom: 25px;
    }

    .footer-widget-title {
        font-size: 15px !important;
        margin-bottom: 12px !important;
    }

    .footer-links ul li {
        margin-bottom: 8px !important;
    }

    .footer-links ul li a {
        font-size: 12px !important;
    }

    .footer-contact-info ul li {
        font-size: 12px !important;
        margin-bottom: 10px !important;
    }

    .social-icon {
        width: 35px !important;
        height: 35px !important;
    }

    .social-icon .iconify {
        font-size: 18px !important;
    }
}
</style>
