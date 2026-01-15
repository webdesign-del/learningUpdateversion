@extends('frontend.layouts.app')

@section('meta')
    @php
        $metaData = getMeta('home');
    @endphp
    <meta name="description" content="{{ __($metaData['meta_description']) }}">
    <meta name="keywords" content="{{ __($metaData['meta_keyword']) }}">
@endsection

@push('style')
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/intl-tel-input/17.0.8/css/intlTelInput.css">
    <style>
        /* CSS variables for consistency */
        :root {
            --brand-pink: #d45276;
            --brand-blue: #3e73b9;
            --accent-indigo: #5c67f2;
        }

        /* Utility Classes */
        .rounded-3xl { border-radius: 2rem !important; }
        .shadow-soft { box-shadow: 0 10px 30px rgba(0,0,0,0.05); }

        /* 1. Hero Section */
        .hero-section {
            position: relative;
            min-height: 550px;
            display: flex;
            align-items: center;
            color: #ffffff;
            overflow: hidden;
        }
        .hero-img {
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            object-fit: cover;
            z-index: -2;
        }
        .hero-overlay {
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: linear-gradient(to right, rgba(30, 42, 74, 0.95), rgba(47, 70, 116, 0.8), rgba(79, 111, 167, 0.7));
            z-index: -1;
        }

        /* 2. Programmes Section */
        .prog-card {
            border: none;
            border-radius: 1.5rem;
            transition: transform 0.3s ease;
            background: #fff;
            height: 100%;
        }
        .prog-card:hover { transform: translateY(-10px); }
        .prog-card img { border-radius: 1.5rem 1.5rem 0 0; height: 220px; object-fit: cover; }

        /* 3. Filter Buttons */
        .btn-filter {
            border-radius: 50px;
            padding: 8px 25px;
            margin: 5px;
            border: 1px solid #dee2e6;
            background: #fff;
            font-size: 0.9rem;
            transition: 0.3s;
        }
        .btn-filter.active { background-color: var(--accent-indigo); color: white; border-color: var(--accent-indigo); }

        /* 4. Application Form */
        .app-form-container {
            background: #ffffff;
            border-radius: 2.5rem;
            padding: 45px;
            border: 1px solid #f0f0f0;
        }
        .form-control-custom {
            border-radius: 12px;
            padding: 14px 20px;
            border: 1px solid #ced4da;
            margin-bottom: 1.2rem;
        }
        .iti { width: 100%; }

        /* 5. FAQ Section */
        .faq-gradient-box {
            background: linear-gradient(135deg, #20417e 0%, #3a5594 100%);
            border-radius: 2.5rem;
            padding: 60px;
            color: white;
        }
        .faq-card {
            background: rgba(255, 255, 255, 0.98);
            border-radius: 1rem !important;
            margin-bottom: 1rem;
            border: none;
        }
        .faq-trigger {
            font-weight: 700;
            color: #1e293b;
            padding: 20px;
            text-decoration: none !important;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        @media (max-width: 768px) {
            .mobile-scroll-x {
                display: flex;
                overflow-x: auto;
                scroll-snap-type: x mandatory;
                padding-bottom: 20px;
            }
            .mobile-scroll-x > div { flex: 0 0 85%; scroll-snap-align: center; margin-right: 15px; }
            .hero-section { min-height: 450px; text-align: center; }
        }
    </style>
@endpush

@section('content')

<section class="hero-section">
    <img src="https://media.istockphoto.com/id/2177969532/photo/a-laboratory-technician-in-a-fertility-clinic-carefully-fertilizes-an-egg-under-controlled.jpg?b=1&s=612x612&w=0&k=20&c=NCifZ4b4HIBOjXZXsgp-t8edWOTA9lHtFCwMQqs1ObU=" class="hero-img">
    <div class="hero-overlay"></div>
    <div class="container">
        <div class="row">
            <div class="col-lg-7" style="margin-top:10%">
                <h1 class="display-3 font-weight-bold mb-3 text-white mt-5" style="line-height: 1;font-weight:600">Advanced IVF & Embryology Training Programmes</h1>
                <p class="lead mb-3 text-white" >Learn from India’s leading fertility experts with hands-on training inside fully-equipped embryology and ICSI laboratories.</p>
                <div class="d-flex flex-wrap gap-3">
                    <a href="#our-courses" class="btn btn-lg rounded-pill px-5 mr-3 mb-2 text-white py-2" style="background: var(--brand-pink);">View Courses</a>
                    <a href="#apply-training" class="btn btn-lg btn-outline-light rounded-pill px-5 mb-2 py-2">Apply Now</a>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="py-5" style="background: #fffafa;">
    <div class="container py-5">
        <h2 class="text-center font-weight-bold mb-5" style="font-size: 2.5rem;">Programmes We Offer</h2>
        <div class="row mobile-scroll-x">
            <div class="col-md-4">
                <div class="prog-card shadow-soft mb-4">
                    <img src="https://images.unsplash.com/photo-1584515933487-779824d29309?w=500" class="w-100">
                    <div class="p-4 text-center">
                        <h4 class="font-weight-bold">Clinical IVF Training</h4>
                        <p class="text-muted small">Comprehensive exposure to patient consultation, stimulation protocols, retrieval & transfer workflows.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="prog-card shadow-soft mb-4">
                    <img src="https://images.unsplash.com/photo-1604881991720-f91add269bed?w=500" class="w-100">
                    <div class="p-4 text-center">
                        <h4 class="font-weight-bold">Embryology & ART Lab</h4>
                        <p class="text-muted small">Master ICSI, vitrification, embryo grading, culture and advanced lab protocols.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="prog-card shadow-soft mb-4">
                    <img src="https://images.unsplash.com/photo-1581092795360-664cf7f9a0dd?w=500" class="w-100">
                    <div class="p-4 text-center">
                        <h4 class="font-weight-bold">Fertility Counselling</h4>
                        <p class="text-muted small">Training in patient psychology, ethical communication, and psychology of fertility care.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="py-5 bg-white">
    <div class="container py-5">
        <h2 class="text-center font-weight-bold mb-5" style="font-size: 2.5rem;">Why Choose Our Academy?</h2>
        <div class="row px-md-5">
            @php
            $reasons = [
                'Real-world training inside active IVF labs — not just theory.',
                'Mentorship by experienced specialists & embryologists.',
                'Access to cutting-edge technologies like ICSI & Robots.',
                'Certification recognized across India with placement support.'
            ];
            @endphp
            @foreach($reasons as $r)
            <div class="col-md-6 mb-4 d-flex">
                <div class="mr-3 text-primary"><i class="fas fa-check-circle fa-2x"></i></div>
                <p class="mb-0 h5 font-weight-normal text-secondary">{{ $r }}</p>
            </div>
            @endforeach
        </div>
    </div>
</section>

<section id="our-courses" class="py-5" style="background: #f4f8fb;">
    <div class="container py-5">
        <div class="text-center mb-5">
            <h2 class="font-weight-bold" style="font-size: 2.8rem;">Our Courses</h2>
            <p class="text-muted lead">Choose from specialised training programmes in IVF & Reproduction.</p>
            <div class="d-flex flex-wrap justify-content-center mt-4" id="filters">
                <button class="btn-filter active" data-f="all">All</button>
                <button class="btn-filter" data-f="embryology">Embryology</button>
                <button class="btn-filter" data-f="clinical">Clinical IVF</button>
                <button class="btn-filter" data-f="counselling">Counselling</button>
            </div>
        </div>
        <div class="row">
            <div class="col-md-4 c-item" data-cat="embryology">
                <div class="prog-card shadow-soft mb-4 p-3">
                    <img src="https://images.unsplash.com/photo-1604881991720-f91add269bed?w=400" class="rounded-3xl w-100">
                    <div class="pt-4 px-2">
                        <h5 class="font-weight-bold">Embryology Masterclass</h5>
                        <p class="text-muted small">ICSI, vitrification, grading & culture training.</p>
                        <span class="badge badge-pill badge-primary px-3 py-2">7 Days</span>
                    </div>
                </div>
            </div>
            <div class="col-md-4 c-item" data-cat="clinical">
                <div class="prog-card shadow-soft mb-4 p-3">
                    <img src="https://images.unsplash.com/photo-1584515933487-779824d29309?w=400" class="rounded-3xl w-100">
                    <div class="pt-4 px-2">
                        <h5 class="font-weight-bold">Clinical Masterclass</h5>
                        <p class="text-muted small">Stimulation and OT exposure cases.</p>
                        <span class="badge badge-pill badge-info px-3 py-2">14 Days</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<section id="apply-training" class="py-5 bg-white">
    <div class="container py-5">
        <div class="text-center mb-5">
            <h2 class="fw-bold text-dark mb-3 display-6">
                Apply for Training Programme
            </h2>
            <p class="fs-5 text-secondary mx-auto lh-lg" style="max-width: 48rem;">
                Begin your journey with India IVF Academy. Submit your application and our coordinator will connect with you regarding programme details, schedules and available seats.
            </p>
        </div>

        <div class="row align-items-center">
            <div class="col-md-6 pr-lg-5 mb-5 mb-md-0">
                <img src="https://blog.labtag.com/wp-content/uploads/2022/09/0183-Lab-Training-678x428px.jpg" class="img-fluid rounded-3xl shadow-soft mb-4">
                <h2 class="display-5 font-weight-bold">Start Your Application</h2>
                <p class="text-muted lead">Reserve your training slot today with highly-experienced embryologists.</p>
            </div>
            <div class="col-md-6">
                <div class="app-form-container shadow-soft">
                    <form>
                        <input type="text" class="form-control form-control-custom" placeholder="Full Name" required>
                        <input type="email" class="form-control form-control-custom" placeholder="Email Address" required>
                        <input type="tel" id="tel_input" class="form-control form-control-custom w-100" required>
                        <select class="form-control form-control-custom">
                            <option selected disabled>Select Programme</option>
                            <option>Embryology Masterclass</option>
                            <option>Clinical IVF Training</option>
                        </select>
                        <textarea class="form-control form-control-custom" rows="3" placeholder="Your Message (Optional)"></textarea>
                        <button type="submit" class="btn btn-block py-3 rounded-pill text-white font-weight-bold w-100" style="background: var(--accent-indigo);">Submit Application</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

{{-- <section class="py-5 mb-5">
    <div class="container">
        <div class="faq-gradient-box shadow-soft">
            <h2 class="mb-4 font-weight-bold" style="font-size: 2.5rem;">Questions About IVF & Fertility</h2>
            <p class="mb-5">Understanding your options is the first step toward hope.</p>
            <div class="accordion" id="faqAccordion">
                <div class="accordion-item faq-card">
                    <a class="faq-trigger" data-toggle="collapse" href="#f1">
                        What is IVF and how does it work? <i class="fas fa-chevron-down text-pink"></i>
                    </a>
                    <div id="f1" class="collapse show" data-parent="#faqAccordion">
                        <div class="card-body text-dark">IVF combines eggs and sperm in a lab to create embryos for transfer.</div>
                    </div>
                </div>
                <div class="accordion-item faq-card">
                    <a class="faq-trigger collapsed" data-toggle="collapse" href="#f2">
                        What is the success rate? <i class="fas fa-chevron-down text-pink"></i>
                    </a>
                    <div id="f2" class="collapse" data-parent="#faqAccordion">
                        <div class="card-body text-dark">Success rates vary but typically range from 40% to 60%.</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section> --}}
    {{-- @if($home->faq_area == 1)
    <section class="faq-area home-page-faq-area section-t-space">
        <div class="container-fluid px-5">

            <!-- FAQ Shape Image Start-->
            <div class="faq-area-shape"></div>
            <!-- FAQ Shape Image End-->

            <div class="row align-items-center">
                <div class="col-md-12 col-lg-12 col-xl-12">

                    <div class="section-title text-center">
                        <h3 class="section-heading fw-bold" style="color: #3e73b9; line-height: 1.2;">{{ __(get_option('faq_title')) }}</h3>
                        <p class="section-sub-heading" style="color: #414042;">{{ __(get_option('faq_subtitle')) }}</p>
                    </div>

                    <div class="accordion" id="accordionExample" style="max-width: 80%; margin: 0 auto;">
                        @foreach($faqQuestions as $key => $faqQuestion)
                            <div class="accordion-item">
                                <h2 class="accordion-header text-center" id="heading_{{ $key }}">
                                    <button class="accordion-button font-medium font-18 {{ $key == 0 ? '' : 'collapsed' }}" type="button" data-bs-toggle="collapse"
                                            data-bs-target="#collapse_{{ $key }}"
                                            aria-expanded="{{ $key == 0 ? 'true' : 'false' }}" aria-controls="collapse_{{ $key }}">
                                        {{ $key+1 }}. {{ __($faqQuestion->question) }}
                                    </button>
                                </h2>
                                <div id="collapse_{{ $key }}" class="accordion-collapse collapse {{ $key == 0 ? 'show' : '' }}" aria-labelledby="heading_{{ $key }}"
                                    data-bs-parent="#accordionExample">
                                    <div class="accordion-body">
                                        {{ __($faqQuestion->answer) }}
                                    </div>
                                </div>
                            </div>
                        @endforeach
                    </div>
                </div>
            </div>
        </div>
    </section>
    @endif --}}
<section class="position-relative text-white py-5 overflow-hidden"
    style="background: linear-gradient(90deg, #20417e, #3a5594, #778aaf);">

    <!-- Background image -->
    <div class="position-absolute top-0 start-0 w-100 h-100">
        <img src="https://images.pexels.com/photos/2880897/pexels-photo-2880897.jpeg"
             alt="IVF background"
             class="w-100 h-100 object-fit-cover opacity-25">
    </div>

    <div class="container position-relative z-1 px-3 px-lg-5">
        <div class="col-lg-8">

            <h2 class="fw-bold mb-4 display-6 lh-sm text-white">
                Questions About
                <span class="text-white">IVF and Fertility Treatments</span>
            </h2>

            <p class="text-light opacity-75 mb-5">
                Understanding your options is the first step toward hope.
                Here are some of the most common questions our fertility experts answer every day.
            </p>

            <!-- Accordion -->
            <div class="accordion" id="faqAccordion">

                <!-- Item 1 -->
                <div class="accordion-item border-0 mb-3 rounded shadow">
                    <h2 class="accordion-header">
                        <button class="accordion-button fw-semibold rounded-top"
                                type="button"
                                data-bs-toggle="collapse"
                                data-bs-target="#faq1">
                            What is IVF and how does it work?
                        </button>
                    </h2>
                    <div id="faq1" class="accordion-collapse collapse show"
                         data-bs-parent="#faqAccordion">
                        <div class="accordion-body text-secondary">
                            IVF combines eggs and sperm in a lab to create embryos,
                            which are then transferred to the uterus.
                        </div>
                    </div>
                </div>

                <!-- Item 2 -->
                <div class="accordion-item border-0 mb-3 rounded shadow">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed fw-semibold"
                                type="button"
                                data-bs-toggle="collapse"
                                data-bs-target="#faq2">
                            What is the success rate of IVF?
                        </button>
                    </h2>
                    <div id="faq2" class="accordion-collapse collapse"
                         data-bs-parent="#faqAccordion">
                        <div class="accordion-body text-secondary">
                            Success rates range between 40–60% depending on age,
                            health, and medical conditions.
                        </div>
                    </div>
                </div>

                <!-- Item 3 -->
                <div class="accordion-item border-0 rounded shadow">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed fw-semibold"
                                type="button"
                                data-bs-toggle="collapse"
                                data-bs-target="#faq3">
                            Is IVF painful or risky?
                        </button>
                    </h2>
                    <div id="faq3" class="accordion-collapse collapse"
                         data-bs-parent="#faqAccordion">
                        <div class="accordion-body text-secondary">
                            IVF is minimally invasive and anesthesia ensures the
                            process is comfortable and safe.
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</section>

@endsection

@push('script')
    <script src="https://cdnjs.cloudflare.com/ajax/libs/intl-tel-input/17.0.8/js/intlTelInput.min.js"></script>
    <script>
        // Init Phone
        window.intlTelInput(document.querySelector("#tel_input"), {
            initialCountry: "in",
            separateDialCode: true,
            utilsScript: "https://cdnjs.cloudflare.com/ajax/libs/intl-tel-input/17.0.8/js/utils.js"
        });

        // Filter Logic
        $(document).on('click', '.btn-filter', function() {
            $(".btn-filter").removeClass("active");
            $(this).addClass("active");
            let f = $(this).data('f');
            if(f === 'all') { $('.c-item').fadeIn(); }
            else { $('.c-item').hide(); $('.c-item[data-cat="'+f+'"]').fadeIn(); }
        });
    </script>
@endpush
