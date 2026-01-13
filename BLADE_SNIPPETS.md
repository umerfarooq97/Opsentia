# Opsentia - Ready-to-Use Blade Template Snippets

This file contains ready-to-paste code snippets for customizing the remaining pages of the Opsentia website.

---

## 📄 Projects Page (resources/views/pages/project.blade.php)

Replace the projects grid section with this dynamic version:

```blade
@extends('layouts.app')

@section('title', 'Our Projects - Opsentia')

@section('content')
    <!-- Page Header Start -->
    <div class="container-fluid page-header py-5">
        <div class="container text-center py-5">
            <h1 class="display-2 text-white mb-4 animated slideInDown">Our Projects</h1>
            <nav aria-label="breadcrumb animated slideInDown">
                <ol class="breadcrumb justify-content-center mb-0">
                    <li class="breadcrumb-item"><a href="{{ url('/') }}">Home</a></li>
                    <li class="breadcrumb-item text-white" aria-current="page">Projects</li>
                </ol>
            </nav>
        </div>
    </div>
    <!-- Page Header End -->

    <!-- Projects Start -->
    <div class="container-fluid project py-5 mb-5">
        <div class="container">
            <div class="text-center mx-auto pb-5 wow fadeIn" data-wow-delay=".3s" style="max-width: 800px;">
                <h5 class="text-primary">Our Portfolio</h5>
                <h1>20 Industry-Level Projects Across 4 Core Services</h1>
                <p class="mt-3">Explore our comprehensive portfolio of real-world projects spanning DevOps, AI/ML, Full Stack Web Development, and Cloud Infrastructure.</p>
            </div>

            @php
                $categories = [
                    'devops' => ['name' => 'DevOps', 'icon' => 'fa-cogs'],
                    'ai_ml' => ['name' => 'AI/ML', 'icon' => 'fa-brain'],
                    'fullstack' => ['name' => 'Full Stack Web Development', 'icon' => 'fa-laptop-code'],
                    'cloud' => ['name' => 'Cloud Infrastructure', 'icon' => 'fa-cloud']
                ];
            @endphp

            @foreach($categories as $key => $category)
                <div class="mb-5">
                    <div class="text-center mb-4">
                        <h3 class="text-primary">
                            <i class="fa {{ $category['icon'] }} me-2"></i>
                            {{ $category['name'] }}
                        </h3>
                    </div>
                    <div class="row g-4">
                        @foreach(config("projects.{$key}", []) as $index => $project)
                        <div class="col-md-6 col-lg-4 wow fadeIn" data-wow-delay=".{{ 3 + ($index * 2) }}s">
                            <div class="project-item h-100">
                                <div class="project-img">
                                    <img src="img/project-{{ (($index % 6) + 1) }}.jpg" class="img-fluid w-100 rounded" alt="{{ $project['name'] }}">
                                    <div class="project-content">
                                        <a href="{{ $project['github'] }}" target="_blank" class="text-center">
                                            <h4 class="text-secondary">{{ $project['name'] }}</h4>
                                            <p class="m-0 text-white mb-2">{{ $project['description'] }}</p>
                                            <small class="text-white-50 d-block">
                                                <i class="fa fa-code me-1"></i>{{ $project['tech_stack'] }}
                                            </small>
                                            <small class="text-white d-block mt-2">
                                                <i class="fab fa-github me-1"></i>View on GitHub
                                            </small>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                        @endforeach
                    </div>
                </div>
            @endforeach
        </div>
    </div>
    <!-- Projects End -->
@endsection
```

---

## 📄 Services Page (resources/views/pages/service.blade.php)

Replace the services section with Opsentia's 4 core services:

```blade
@extends('layouts.app')

@section('title', 'Our Services - Opsentia')

@section('content')
    <!-- Page Header Start -->
    <div class="container-fluid page-header py-5">
        <div class="container text-center py-5">
            <h1 class="display-2 text-white mb-4 animated slideInDown">Our Services</h1>
            <nav aria-label="breadcrumb animated slideInDown">
                <ol class="breadcrumb justify-content-center mb-0">
                    <li class="breadcrumb-item"><a href="{{ url('/') }}">Home</a></li>
                    <li class="breadcrumb-item text-white" aria-current="page">Services</li>
                </ol>
            </nav>
        </div>
    </div>
    <!-- Page Header End -->

    <!-- Services Start -->
    <div class="container-fluid services py-5 mb-5">
        <div class="container">
            <div class="text-center mx-auto pb-5 wow fadeIn" data-wow-delay=".3s" style="max-width: 800px;">
                <h5 class="text-primary">What We Offer</h5>
                <h1>Enterprise-Grade Technology Solutions</h1>
                <p class="mt-3">Opsentia delivers cutting-edge solutions across four core service areas, powered by expert teams and industry-leading technologies.</p>
            </div>

            <!-- DevOps -->
            <div class="row g-5 mb-5 align-items-center">
                <div class="col-lg-6 wow fadeIn" data-wow-delay=".3s">
                    <div class="services-item bg-light p-5 rounded">
                        <div class="text-center">
                            <i class="fa fa-cogs fa-7x mb-4 text-primary"></i>
                            <h2 class="mb-4">DevOps</h2>
                        </div>
                        <p class="mb-4">Transform your software delivery with our comprehensive DevOps solutions. We streamline development pipelines through CI/CD automation, infrastructure as code, and containerization.</p>
                        <h5 class="text-primary mb-3">Key Offerings:</h5>
                        <ul class="list-unstyled">
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>CI/CD Pipeline Setup & Optimization</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Infrastructure as Code (Terraform, Ansible)</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Container Orchestration (Kubernetes, Docker)</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Monitoring & Alerting Systems</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Security & Compliance Automation</li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-6 wow fadeIn" data-wow-delay=".5s">
                    <img src="img/about-1.jpg" class="img-fluid rounded" alt="DevOps Services">
                </div>
            </div>

            <!-- AI/ML -->
            <div class="row g-5 mb-5 align-items-center">
                <div class="col-lg-6 wow fadeIn" data-wow-delay=".3s">
                    <img src="img/about-2.jpg" class="img-fluid rounded" alt="AI/ML Services">
                </div>
                <div class="col-lg-6 wow fadeIn" data-wow-delay=".5s">
                    <div class="services-item bg-light p-5 rounded">
                        <div class="text-center">
                            <i class="fa fa-brain fa-7x mb-4 text-primary"></i>
                            <h2 class="mb-4">AI/ML</h2>
                        </div>
                        <p class="mb-4">Harness the power of artificial intelligence and machine learning to drive innovation. Our AI/ML solutions deliver intelligent automation, predictive analytics, and data-driven insights.</p>
                        <h5 class="text-primary mb-3">Key Offerings:</h5>
                        <ul class="list-unstyled">
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Custom ML Model Development</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Natural Language Processing (NLP)</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Computer Vision Solutions</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Predictive Analytics & Forecasting</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>AI-Powered Chatbots & Automation</li>
                        </ul>
                    </div>
                </div>
            </div>

            <!-- Full Stack Web Development -->
            <div class="row g-5 mb-5 align-items-center">
                <div class="col-lg-6 wow fadeIn" data-wow-delay=".3s">
                    <div class="services-item bg-light p-5 rounded">
                        <div class="text-center">
                            <i class="fa fa-laptop-code fa-7x mb-4 text-primary"></i>
                            <h2 class="mb-4">Full Stack Web Development</h2>
                        </div>
                        <p class="mb-4">Build scalable, responsive web applications that deliver exceptional user experiences. Our full-stack expertise spans modern frameworks and cutting-edge technologies.</p>
                        <h5 class="text-primary mb-3">Key Offerings:</h5>
                        <ul class="list-unstyled">
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>React, Vue.js, Next.js Frontend Development</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Laravel, Node.js, Django Backend Development</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>RESTful API & GraphQL Development</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Database Design & Optimization</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Progressive Web Apps (PWA)</li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-6 wow fadeIn" data-wow-delay=".5s">
                    <img src="img/service-1.jpg" class="img-fluid rounded" alt="Full Stack Development">
                </div>
            </div>

            <!-- Cloud Infrastructure -->
            <div class="row g-5 align-items-center">
                <div class="col-lg-6 wow fadeIn" data-wow-delay=".3s">
                    <img src="img/service-2.jpg" class="img-fluid rounded" alt="Cloud Infrastructure">
                </div>
                <div class="col-lg-6 wow fadeIn" data-wow-delay=".5s">
                    <div class="services-item bg-light p-5 rounded">
                        <div class="text-center">
                            <i class="fa fa-cloud fa-7x mb-4 text-primary"></i>
                            <h2 class="mb-4">Cloud Infrastructure</h2>
                        </div>
                        <p class="mb-4">Design, deploy, and optimize robust cloud solutions across AWS, Azure, and GCP. Our cloud experts ensure scalability, security, and cost-effectiveness.</p>
                        <h5 class="text-primary mb-3">Key Offerings:</h5>
                        <ul class="list-unstyled">
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Cloud Architecture Design & Consulting</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Cloud Migration Services</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Serverless Application Development</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Cloud Cost Optimization</li>
                            <li class="mb-2"><i class="fa fa-check text-primary me-2"></i>Disaster Recovery & Backup Solutions</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Services End -->
@endsection
```

---

## 📄 About Page (resources/views/pages/about.blade.php)

Update the about section with Opsentia information:

```blade
<!-- About Section -->
<div class="container-fluid py-5 my-5">
    <div class="container pt-5">
        <div class="row g-5">
            <div class="col-lg-5 col-md-6 col-sm-12 wow fadeIn" data-wow-delay=".3s">
                <div class="h-100 position-relative">
                    <img src="img/about-1.jpg" class="img-fluid w-75 rounded" alt="" style="margin-bottom: 25%;">
                    <div class="position-absolute w-75" style="top: 25%; left: 25%;">
                        <img src="img/about-2.jpg" class="img-fluid w-100 rounded" alt="">
                    </div>
                </div>
            </div>
            <div class="col-lg-7 col-md-6 col-sm-12 wow fadeIn" data-wow-delay=".5s">
                <h5 class="text-primary">About Opsentia</h5>
                <h1 class="mb-4">Leading Software Solutions Company</h1>
                
                <h4 class="text-primary mb-3">Our Story</h4>
                <p class="mb-4">Founded by Muhammad Umer Farooq and Aneeqa Kamran, Opsentia was born from a vision to deliver enterprise-grade technology solutions that transform businesses. We specialize in four core areas: DevOps, AI/ML, Full Stack Web Development, and Cloud Infrastructure.</p>
                
                <h4 class="text-primary mb-3">Our Team</h4>
                <p class="mb-4">Opsentia is powered by 5+ dedicated full-stack teams, each comprising highly skilled professionals:</p>
                <div class="row g-3 mb-4">
                    <div class="col-sm-6">
                        <div class="d-flex align-items-center">
                            <i class="fa fa-check-circle text-primary me-2"></i>
                            <span>Project Managers</span>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="d-flex align-items-center">
                            <i class="fa fa-check-circle text-primary me-2"></i>
                            <span>QA Testers</span>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="d-flex align-items-center">
                            <i class="fa fa-check-circle text-primary me-2"></i>
                            <span>Front End Developers</span>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="d-flex align-items-center">
                            <i class="fa fa-check-circle text-primary me-2"></i>
                            <span>Backend Engineers</span>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="d-flex align-items-center">
                            <i class="fa fa-check-circle text-primary me-2"></i>
                            <span>DevOps Engineers</span>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="d-flex align-items-center">
                            <i class="fa fa-check-circle text-primary me-2"></i>
                            <span>AI Specialists</span>
                        </div>
                    </div>
                </div>
                
                <h4 class="text-primary mb-3">Our Mission</h4>
                <p class="mb-4">To transform businesses through innovative technology solutions that drive measurable results. We combine technical excellence with business acumen to deliver solutions that scale.</p>
                
                <a href="{{ url('/contact') }}" class="btn btn-secondary rounded-pill px-5 py-3 text-white">Get In Touch</a>
            </div>
        </div>
    </div>
</div>
```

---

## 📄 Team Page (resources/views/pages/team.blade.php)

Update team members with founders:

```blade
<!-- Team Section -->
<div class="container-fluid py-5 mb-5 team">
    <div class="container">
        <div class="text-center mx-auto pb-5 wow fadeIn" data-wow-delay=".3s" style="max-width: 800px;">
            <h5 class="text-primary">Our Leadership</h5>
            <h1>Meet the Founders of Opsentia</h1>
            <p class="mt-3">Our leadership team brings decades of combined experience in software development, DevOps, AI/ML, and cloud infrastructure.</p>
        </div>
        
        <div class="row g-5 justify-content-center mb-5">
            <!-- Founder -->
            <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay=".3s">
                <div class="team-item rounded">
                    <div class="team-content">
                        <div class="team-img-icon">
                            <div class="team-img rounded-circle">
                                <img src="img/team-1.jpg" class="img-fluid w-100 rounded-circle" alt="Muhammad Umer Farooq">
                            </div>
                            <div class="team-name text-center py-3">
                                <h4>Muhammad Umer Farooq</h4>
                                <p class="m-0 text-primary">Founder & CEO</p>
                                <p class="text-muted small mt-2">Leading Opsentia's vision and technical strategy</p>
                            </div>
                            <div class="team-icon d-flex justify-content-center pb-4">
                                <a class="btn btn-square btn-secondary text-white rounded-circle m-1" href=""><i class="fab fa-linkedin-in"></i></a>
                                <a class="btn btn-square btn-secondary text-white rounded-circle m-1" href=""><i class="fab fa-github"></i></a>
                                <a class="btn btn-square btn-secondary text-white rounded-circle m-1" href=""><i class="fab fa-twitter"></i></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Co-Founder -->
            <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay=".5s">
                <div class="team-item rounded">
                    <div class="team-content">
                        <div class="team-img-icon">
                            <div class="team-img rounded-circle">
                                <img src="img/team-2.jpg" class="img-fluid w-100 rounded-circle" alt="Aneeqa Kamran">
                            </div>
                            <div class="team-name text-center py-3">
                                <h4>Aneeqa Kamran</h4>
                                <p class="m-0 text-primary">Co-Founder & COO</p>
                                <p class="text-muted small mt-2">Driving operational excellence and client success</p>
                            </div>
                            <div class="team-icon d-flex justify-content-center pb-4">
                                <a class="btn btn-square btn-secondary text-white rounded-circle m-1" href=""><i class="fab fa-linkedin-in"></i></a>
                                <a class="btn btn-square btn-secondary text-white rounded-circle m-1" href=""><i class="fab fa-github"></i></a>
                                <a class="btn btn-square btn-secondary text-white rounded-circle m-1" href=""><i class="fab fa-twitter"></i></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Team Structure -->
        <div class="row g-5">
            <div class="col-12 text-center wow fadeIn" data-wow-delay=".3s">
                <h3 class="mb-4">Our Team Structure</h3>
                <p class="mb-4">Opsentia is powered by 5+ full-stack teams, each dedicated to delivering excellence in their domain.</p>
            </div>
            
            <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay=".3s">
                <div class="bg-light p-4 rounded text-center h-100">
                    <i class="fa fa-users fa-3x text-primary mb-3"></i>
                    <h5>Project Management</h5>
                    <p>Experienced PMs ensuring on-time, on-budget delivery</p>
                </div>
            </div>
            
            <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay=".5s">
                <div class="bg-light p-4 rounded text-center h-100">
                    <i class="fa fa-code fa-3x text-primary mb-3"></i>
                    <h5>Development Teams</h5>
                    <p>Full-stack developers expert in modern frameworks</p>
                </div>
            </div>
            
            <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay=".7s">
                <div class="bg-light p-4 rounded text-center h-100">
                    <i class="fa fa-cogs fa-3x text-primary mb-3"></i>
                    <h5>DevOps & Infrastructure</h5>
                    <p>Cloud and DevOps engineers ensuring reliability</p>
                </div>
            </div>
            
            <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay=".3s">
                <div class="bg-light p-4 rounded text-center h-100">
                    <i class="fa fa-brain fa-3x text-primary mb-3"></i>
                    <h5>AI/ML Specialists</h5>
                    <p>Data scientists and ML engineers driving innovation</p>
                </div>
            </div>
            
            <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay=".5s">
                <div class="bg-light p-4 rounded text-center h-100">
                    <i class="fa fa-check-circle fa-3x text-primary mb-3"></i>
                    <h5>Quality Assurance</h5>
                    <p>QA testers ensuring bug-free, high-quality deliverables</p>
                </div>
            </div>
            
            <div class="col-lg-4 col-md-6 wow fadeIn" data-wow-delay=".7s">
                <div class="bg-light p-4 rounded text-center h-100">
                    <i class="fa fa-headset fa-3x text-primary mb-3"></i>
                    <h5>Client Success</h5>
                    <p>Dedicated support ensuring client satisfaction</p>
                </div>
            </div>
        </div>
    </div>
</div>
```

---

## 🎨 Additional Customization Tips

### 1. Update Page Titles
For each page, update the `@section('title')` to include Opsentia:
```blade
@section('title', 'Services - Opsentia')
@section('title', 'Projects - Opsentia')
@section('title', 'About Us - Opsentia')
@section('title', 'Our Team - Opsentia')
@section('title', 'Contact - Opsentia')
```

### 2. Update Breadcrumbs
Ensure all breadcrumbs link properly:
```blade
<li class="breadcrumb-item"><a href="{{ url('/') }}">Home</a></li>
<li class="breadcrumb-item text-white" aria-current="page">Current Page</li>
```

### 3. Consistent Messaging
Use these key phrases throughout:
- "Leading software company"
- "DevOps, AI/ML, Full Stack Web Development, and Cloud Infrastructure"
- "Enterprise-grade solutions"
- "Transform your business"
- "5+ full-stack teams"

---

## 📧 Contact Information to Use

- **Email**: contact@opsentia.com
- **Phone**: +1 (555) 123-4567
- **Company**: Opsentia
- **Tagline**: "Transform Your Business with Cutting-Edge Technology"

---

## ✅ Checklist for Complete Customization

- [x] Home page updated
- [x] Navbar rebranded
- [x] Footer updated
- [x] Meta tags optimized
- [x] Services defined (4 core services)
- [x] Projects created (20 industry-level projects)
- [x] Team section updated (founders)
- [ ] Projects page (use snippet above)
- [ ] Services page (use snippet above)
- [ ] About page (use snippet above)
- [ ] Team page (use snippet above)
- [ ] Contact page (update with Opsentia info)
- [ ] Add custom favicon
- [ ] Replace placeholder images

---

This file provides all the code you need to complete the Opsentia customization. Simply copy and paste the relevant sections into your Blade templates!
