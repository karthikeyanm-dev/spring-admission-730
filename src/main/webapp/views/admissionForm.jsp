<%-- ============================================================
     admissionForm.jsp  —  Student Admission Form
     View name matches: mv.setViewName("admissionForm")

     Model attributes injected by the controller:
       ${institutionName}  — institute display name
       ${admissionUrl}     — nav link back to form
       ${tagline}          — institute tagline
       ${currentYear}      — current year  (new Date().getYear() + 1900)
       ${formAction}       — form POST target  ("/submit")

     Model: StudentAdmission.java  (field names matched exactly)
     ============================================================ --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admission Form – ${institutionName}</title>

    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500&display=swap"
          rel="stylesheet"/>

    <style>
        /* ─── Design Tokens ─────────────────────────────────── */
        :root {
            --color-bg:           #0b0e1a;
            --color-surface:      #131729;
            --color-surface-2:    #1a1e33;
            --color-border:       rgba(255,255,255,.08);
            --color-border-focus: rgba(201,162,39,.55);
            --color-gold:         #c9a227;
            --color-gold-lite:    #f0cc6e;
            --color-text:         #e8e6df;
            --color-muted:        #7e8099;
            --color-placeholder:  #4a4d63;
            --color-error:        #e05a5a;
            --color-success:      #5abd8c;
            --color-cta-bg:       #c9a227;
            --color-cta-hover:    #f0cc6e;
            --color-cta-text:     #0b0e1a;

            --font-display: 'Playfair Display', Georgia, serif;
            --font-body:    'DM Sans', sans-serif;

            --radius-sm:   6px;
            --radius-md:   10px;
            --radius-lg:   16px;
            --radius-pill: 999px;

            --shadow-glow: 0 0 50px rgba(201,162,39,.15);
            --shadow-card: 0 8px 40px rgba(0,0,0,.5);
            --transition:  .22s ease;
        }

        /* ─── Reset ─────────────────────────────────────────── */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body {
            background:  var(--color-bg);
            color:       var(--color-text);
            font-family: var(--font-body);
            font-weight: 300;
            line-height: 1.6;
            min-height:  100vh;
        }
        a { color: inherit; text-decoration: none; }

        /* ─── Nav ────────────────────────────────────────────── */
        .nav {
            position: sticky; top: 0; z-index: 100;
            display: flex; align-items: center; justify-content: space-between;
            padding: 1.1rem 5vw;
            background: rgba(11,14,26,.85);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid var(--color-border);
        }
        .nav-logo {
            font-family: var(--font-display);
            font-size: 1.15rem;
            color: var(--color-gold-lite);
        }
        .nav-back {
            display: inline-flex; align-items: center; gap: .45rem;
            font-size: .82rem; color: var(--color-muted);
            transition: color var(--transition);
        }
        .nav-back:hover { color: var(--color-gold-lite); }

        /* ─── Page Shell ─────────────────────────────────────── */
        .page {
            max-width: 900px;
            margin: 0 auto;
            padding: 3.5rem 5vw 6rem;
        }

        /* ─── Page Header ────────────────────────────────────── */
        .page-header { margin-bottom: 3rem; }
        .page-eyebrow {
            font-size: .72rem; letter-spacing: .18em; text-transform: uppercase;
            color: var(--color-gold); margin-bottom: .6rem;
        }
        .page-title {
            font-family: var(--font-display);
            font-size: clamp(1.9rem, 4vw, 2.8rem);
            font-weight: 900; line-height: 1.1;
        }
        .page-title span {
            background: linear-gradient(135deg, var(--color-gold), var(--color-gold-lite));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .page-subtitle {
            margin-top: .75rem;
            font-size: .9rem; color: var(--color-muted);
        }

        /* ─── Step Indicator ─────────────────────────────────── */
        .steps {
            display: flex;
            margin-bottom: 2.75rem;
            border-radius: var(--radius-md);
            overflow: hidden;
            border: 1px solid var(--color-border);
        }
        .step {
            display: flex; align-items: center; gap: .65rem;
            flex: 1; padding: 1rem 1.25rem;
            background: var(--color-surface);
            cursor: pointer;
            transition: border-color var(--transition), background var(--transition);
        }
        .step:not(:first-child) { border-left: 1px solid var(--color-border); }
        .step.active { background: var(--color-surface-2); border-color: var(--color-border-focus); }

        .step-num {
            width: 30px; height: 30px; border-radius: 50%;
            display: grid; place-items: center;
            font-size: .78rem; font-weight: 500;
            background: var(--color-border); color: var(--color-muted);
            flex-shrink: 0;
            transition: background var(--transition), color var(--transition);
        }
        .step.active .step-num { background: var(--color-gold); color: var(--color-cta-text); }
        .step.done   .step-num { background: var(--color-success); color: #fff; }
        .step-done-check { display: none; }
        .step.done .step-done-check  { display: inline; }
        .step.done .step-num-digit   { display: none; }

        .step-label {
            font-size: .7rem; text-transform: uppercase;
            letter-spacing: .1em; color: var(--color-muted);
        }
        .step.active .step-label { color: var(--color-gold); }
        .step-name { font-size: .88rem; font-weight: 500; }

        /* ─── Form Card ──────────────────────────────────────── */
        .form-card {
            background: var(--color-surface);
            border: 1px solid var(--color-border);
            border-radius: var(--radius-lg);
            overflow: hidden;
            box-shadow: var(--shadow-card);
        }

        /* ─── Section Panel ──────────────────────────────────── */
        .form-section         { display: none; }
        .form-section.visible { display: block; }

        .section-header {
            padding: 1.75rem 2rem;
            border-bottom: 1px solid var(--color-border);
            background: var(--color-surface-2);
            display: flex; align-items: center; gap: 1rem;
        }
        .section-icon {
            width: 42px; height: 42px;
            border-radius: var(--radius-sm);
            background: rgba(201,162,39,.1);
            border: 1px solid rgba(201,162,39,.25);
            display: grid; place-items: center;
            font-size: 1.1rem; flex-shrink: 0;
        }
        .section-title { font-family: var(--font-display); font-size: 1.2rem; font-weight: 700; }
        .section-desc  { font-size: .78rem; color: var(--color-muted); margin-top: .15rem; }

        /* ─── Form Body ──────────────────────────────────────── */
        .form-body { padding: 2rem; }

        .field-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1.5rem 2rem;
        }
        .field-grid .span-2 { grid-column: 1 / -1; }

        /* ─── Field ──────────────────────────────────────────── */
        .field { display: flex; flex-direction: column; gap: .45rem; }

        .field-label {
            font-size: .78rem; font-weight: 500;
            text-transform: uppercase; letter-spacing: .08em;
            color: var(--color-muted);
            display: flex; align-items: center; gap: .35rem;
        }
        .required-star { color: var(--color-gold); font-size: .9rem; }

        .field-input,
        .field-select {
            width: 100%;
            background: var(--color-surface-2);
            border: 1px solid var(--color-border);
            border-radius: var(--radius-sm);
            padding: .75rem 1rem;
            color: var(--color-text);
            font-family: var(--font-body);
            font-size: .92rem; font-weight: 300;
            outline: none;
            transition: border-color var(--transition), box-shadow var(--transition);
            -webkit-appearance: none; appearance: none;
        }
        .field-input::placeholder { color: var(--color-placeholder); }
        .field-input:focus,
        .field-select:focus {
            border-color: var(--color-border-focus);
            box-shadow: 0 0 0 3px rgba(201,162,39,.08);
        }

        /* Select custom arrow */
        .select-wrap { position: relative; }
        .select-wrap::after {
            content: '▾';
            position: absolute; right: 1rem; top: 50%; transform: translateY(-50%);
            color: var(--color-muted); font-size: .85rem; pointer-events: none;
        }
        .field-select { padding-right: 2.5rem; cursor: pointer; }
        .field-select option,
        .field-select optgroup { background: #1a1e33; color: var(--color-text); }

        /* Gender Radio Pills */
        .radio-group { display: flex; gap: .75rem; flex-wrap: wrap; }
        .radio-option { display: none; }
        .radio-label {
            display: inline-flex; align-items: center; gap: .5rem;
            padding: .6rem 1.15rem;
            border: 1px solid var(--color-border);
            border-radius: var(--radius-pill);
            font-size: .85rem; color: var(--color-muted);
            cursor: pointer; user-select: none;
            transition: all var(--transition);
        }
        .radio-label::before {
            content: '';
            width: 8px; height: 8px; border-radius: 50%;
            background: var(--color-border);
            transition: background var(--transition);
        }
        .radio-option:checked + .radio-label {
            border-color: rgba(201,162,39,.5);
            background: rgba(201,162,39,.08);
            color: var(--color-gold-lite);
        }
        .radio-option:checked + .radio-label::before { background: var(--color-gold); }

        /* Photo preview */
        .photo-row { display: flex; gap: 1.25rem; align-items: flex-start; }
        .photo-preview {
            width: 80px; height: 80px; flex-shrink: 0;
            border-radius: var(--radius-md);
            border: 1px dashed var(--color-border);
            background: var(--color-surface-2);
            display: grid; place-items: center; overflow: hidden;
            transition: border-color var(--transition);
        }
        .photo-preview img { width: 100%; height: 100%; object-fit: cover; display: none; }
        .photo-placeholder  { font-size: 1.6rem; }
        .photo-field-wrap   { flex: 1; display: flex; flex-direction: column; gap: .45rem; }
        .photo-hint { font-size: .74rem; color: var(--color-muted); }

        /* Marks suffix */
        .marks-wrap     { position: relative; }
        .marks-suffix {
            position: absolute; right: 1rem; top: 50%; transform: translateY(-50%);
            font-size: .75rem; color: var(--color-muted); pointer-events: none;
        }
        .marks-field .field-input { padding-right: 3.5rem; }

        /* Validation error */
        .field-error { font-size: .73rem; color: var(--color-error); display: none; }
        .field.has-error .field-input,
        .field.has-error .field-select { border-color: var(--color-error); }
        .field.has-error .field-error   { display: block; }

        /* ─── Form Actions ───────────────────────────────────── */
        .form-actions {
            display: flex; justify-content: flex-end; gap: 1rem;
            padding: 1.5rem 2rem;
            border-top: 1px solid var(--color-border);
            background: var(--color-surface-2);
        }
        .btn {
            display: inline-flex; align-items: center; gap: .55rem;
            padding: .75rem 1.75rem;
            border-radius: var(--radius-pill);
            font-family: var(--font-body); font-size: .9rem; font-weight: 500;
            cursor: pointer; border: none;
            transition: all var(--transition);
        }
        .btn-outline {
            background: transparent;
            border: 1px solid var(--color-border);
            color: var(--color-muted);
        }
        .btn-outline:hover { border-color: rgba(255,255,255,.25); color: var(--color-text); }
        .btn-primary {
            background: var(--color-cta-bg); color: var(--color-cta-text);
            box-shadow: var(--shadow-glow);
        }
        .btn-primary:hover { background: var(--color-cta-hover); transform: translateY(-2px); }
        .btn-primary:active { transform: translateY(0); }
        .btn-icon {
            width: 20px; height: 20px;
            background: rgba(11,14,26,.2); border-radius: 50%;
            display: grid; place-items: center; font-size: .75rem;
        }

        /* ─── Toast ──────────────────────────────────────────── */
        .toast {
            position: fixed; bottom: 2rem; right: 2rem; z-index: 999;
            display: flex; align-items: center; gap: .85rem;
            padding: 1rem 1.5rem;
            background: var(--color-surface-2);
            border: 1px solid rgba(90,189,140,.35);
            border-radius: var(--radius-md);
            box-shadow: var(--shadow-card);
            font-size: .88rem;
            transform: translateY(120%);
            transition: transform .35s cubic-bezier(.34,1.56,.64,1);
        }
        .toast.show { transform: translateY(0); }
        .toast-dot  { width: 8px; height: 8px; border-radius: 50%; background: var(--color-success); }

        /* ─── Responsive ─────────────────────────────────────── */
        @media (max-width: 640px) {
            .field-grid { grid-template-columns: 1fr; }
            .field-grid .span-2 { grid-column: 1; }
            .form-body    { padding: 1.5rem; }
            .form-actions { padding: 1.25rem 1.5rem; }
            .photo-row    { flex-direction: column; }
        }
    </style>
</head>
<body>

<%-- ══════════════════════════════════
     NAV — uses ${institutionName} and ${admissionUrl} from ModelAndView
══════════════════════════════════ --%>
<nav class="nav">
    <div class="nav-logo">${institutionName}</div>
    <a href="${admissionUrl}" class="nav-back">← Back to Home</a>
</nav>

<%-- ══════════════════════════════════
     PAGE SHELL
══════════════════════════════════ --%>
<div class="page">

    <%-- Page Header — ${institutionName} and ${currentYear} from ModelAndView --%>
    <header class="page-header">
        <p class="page-eyebrow">Admissions ${currentYear + 1900}</p>
        <h1 class="page-title">Student <span>Application</span> Form</h1>
        <p class="page-subtitle">
            ${institutionName} — ${tagline}<br/>
            Fields marked <span style="color:var(--color-gold)">★</span> are required.
        </p>
    </header>

    <%-- Step Indicator --%>
    <div class="steps" id="stepIndicator">
        <div class="step active" id="tab-1" onclick="goToSection(1)">
            <div class="step-num">
                <span class="step-num-digit">1</span>
                <span class="step-done-check">✓</span>
            </div>
            <div>
                <div class="step-label">Section 01</div>
                <div class="step-name">Personal Details</div>
            </div>
        </div>
        <div class="step" id="tab-2" onclick="goToSection(2)">
            <div class="step-num">
                <span class="step-num-digit">2</span>
                <span class="step-done-check">✓</span>
            </div>
            <div>
                <div class="step-label">Section 02</div>
                <div class="step-name">Educational Details</div>
            </div>
        </div>
    </div>

    <%-- ══════════════════════════════════
         FORM — action from ${formAction} ModelAndView token
         method="get" so params are visible in URL during dev;
         change to post for production
    ══════════════════════════════════ --%>
    <form id="admissionForm" action="${formAction}" method="POST" novalidate>

        <div class="form-card">

            <!-- ════════════════════════════
                 SECTION 1 — PERSONAL DETAILS
                 Maps to StudentAdmission fields:
                   name, gender, age, number, email,
                   parentName, emergencyContact, bloodGroup, location
            ════════════════════════════ -->
            <div class="form-section visible" id="section-1">

                <div class="section-header">
                    <div class="section-icon">👤</div>
                    <div>
                        <div class="section-title">Personal Details</div>
                        <div class="section-desc">Basic contact and personal information</div>
                    </div>
                </div>

                <div class="form-body">
                    <div class="field-grid">

                        <%-- name : String name --%>
                        <div class="field" id="field-name">
                            <label class="field-label" for="name">
                                Full Name <span class="required-star">★</span>
                            </label>
                            <input
                                    class="field-input"
                                    type="text"
                                    id="name"
                                    name="name"
                                    placeholder="e.g. Arjun Krishnamurthy"
                                    autocomplete="name"
                                    required
                            />
                            <span class="field-error">Please enter your full name.</span>
                        </div>

                        <%-- age : String age --%>
                        <div class="field" id="field-age">
                            <label class="field-label" for="age">
                                Age <span class="required-star">★</span>
                            </label>
                            <input
                                    class="field-input"
                                    type="number"
                                    id="age"
                                    name="age"
                                    placeholder="e.g. 20"
                                    min="15" max="60"
                                    required
                            />
                            <span class="field-error">Enter a valid age (15 – 60).</span>
                        </div>

                        <%-- email : String email --%>
                        <div class="field" id="field-email">
                            <label class="field-label" for="email">
                                Email Address <span class="required-star">★</span>
                            </label>
                            <input
                                    class="field-input"
                                    type="email"
                                    id="email"
                                    name="email"
                                    placeholder="you@example.com"
                                    autocomplete="email"
                                    required
                            />
                            <span class="field-error">Enter a valid email address.</span>
                        </div>

                        <%-- number : String number --%>
                        <div class="field" id="field-number">
                            <label class="field-label" for="number">
                                Mobile Number <span class="required-star">★</span>
                            </label>
                            <input
                                    class="field-input"
                                    type="tel"
                                    id="number"
                                    name="number"
                                    placeholder="+91 98765 43210"
                                    pattern="[0-9+\s\-]{7,15}"
                                    autocomplete="tel"
                                    required
                            />
                            <span class="field-error">Enter a valid phone number.</span>
                        </div>

                        <%-- gender : String gender — radio pills --%>
                        <div class="field span-2" id="field-gender">
                            <label class="field-label">
                                Gender <span class="required-star">★</span>
                            </label>
                            <div class="radio-group">

                                <input class="radio-option" type="radio"
                                       name="gender" id="gMale" value="Male"/>
                                <label class="radio-label" for="gMale">♂ Male</label>

                                <input class="radio-option" type="radio"
                                       name="gender" id="gFemale" value="Female"/>
                                <label class="radio-label" for="gFemale">♀ Female</label>

                                <input class="radio-option" type="radio"
                                       name="gender" id="gOther" value="Other"/>
                                <label class="radio-label" for="gOther">⚧ Other</label>

                                <input class="radio-option" type="radio"
                                       name="gender" id="gNone" value="Prefer not to say"/>
                                <label class="radio-label" for="gNone">— Prefer not to say</label>

                            </div>
                            <span class="field-error" id="genderError" style="display:none">
                                Please select a gender option.
                            </span>
                        </div>

                        <%-- bloodGroup : String bloodGroup — full global dropdown --%>
                        <div class="field" id="field-bloodGroup">
                            <label class="field-label" for="bloodGroup">
                                Blood Group <span class="required-star">★</span>
                            </label>
                            <div class="select-wrap">
                                <select class="field-select" id="bloodGroup" name="bloodGroup" required>

                                    <option value="" disabled selected>— Select blood group —</option>

                                    <optgroup label="ABO + Rh System">
                                        <option value="A+">A  Positive (A+)</option>
                                        <option value="A-">A  Negative (A−)</option>
                                        <option value="B+">B  Positive (B+)</option>
                                        <option value="B-">B  Negative (B−)</option>
                                        <option value="AB+">AB Positive (AB+)</option>
                                        <option value="AB-">AB Negative (AB−)</option>
                                        <option value="O+">O  Positive (O+)</option>
                                        <option value="O-">O  Negative (O−)</option>
                                    </optgroup>

                                    <optgroup label="A1 / A2 Subgroups">
                                        <option value="A1+">A1  Positive (A1+)</option>
                                        <option value="A1-">A1  Negative (A1−)</option>
                                        <option value="A2+">A2  Positive (A2+)</option>
                                        <option value="A2-">A2  Negative (A2−)</option>
                                        <option value="A1B+">A1B Positive (A1B+)</option>
                                        <option value="A1B-">A1B Negative (A1B−)</option>
                                        <option value="A2B+">A2B Positive (A2B+)</option>
                                        <option value="A2B-">A2B Negative (A2B−)</option>
                                    </optgroup>

                                    <optgroup label="Rare Groups">
                                        <option value="Bombay-hh">Bombay (hh)</option>
                                        <option value="Rh-null">Rh-null (Golden Blood)</option>
                                    </optgroup>

                                </select>
                            </div>
                            <span class="field-error">Please select your blood group.</span>
                        </div>

                        <%-- location : String location --%>
                        <div class="field" id="field-location">
                            <label class="field-label" for="location">
                                Location / City <span class="required-star">★</span>
                            </label>
                            <input
                                    class="field-input"
                                    type="text"
                                    id="location"
                                    name="location"
                                    placeholder="e.g. Chennai, Tamil Nadu"
                                    required
                            />
                            <span class="field-error">Please enter your location.</span>
                        </div>

                        <%-- parentName : String parentName --%>
                        <div class="field" id="field-parentName">
                            <label class="field-label" for="parentName">
                                Parent / Guardian Name <span class="required-star">★</span>
                            </label>
                            <input
                                    class="field-input"
                                    type="text"
                                    id="parentName"
                                    name="parentName"
                                    placeholder="e.g. Ramesh Krishnamurthy"
                                    required
                            />
                            <span class="field-error">Please enter parent / guardian name.</span>
                        </div>

                        <%-- emergencyContact : String emergencyContact --%>
                        <div class="field" id="field-emergencyContact">
                            <label class="field-label" for="emergencyContact">
                                Emergency Contact <span class="required-star">★</span>
                            </label>
                            <input
                                    class="field-input"
                                    type="tel"
                                    id="emergencyContact"
                                    name="emergencyContact"
                                    placeholder="+91 90000 00000"
                                    pattern="[0-9+\s\-]{7,15}"
                                    required
                            />
                            <span class="field-error">Enter a valid emergency contact number.</span>
                        </div>

                    </div><%-- /field-grid --%>
                </div><%-- /form-body --%>

                <div class="form-actions">
                    <button type="button" class="btn btn-primary" onclick="validateAndNext()">
                        Next: Educational Details
                        <span class="btn-icon">→</span>
                    </button>
                </div>

            </div><%-- /section-1 --%>


            <!-- ════════════════════════════
                 SECTION 2 — EDUCATIONAL DETAILS
                 Maps to StudentAdmission fields:
                   sslcMarks, hscMarks, course, photoUrl
            ════════════════════════════ -->
            <div class="form-section" id="section-2">

                <div class="section-header">
                    <div class="section-icon">🎓</div>
                    <div>
                        <div class="section-title">Educational Details</div>
                        <div class="section-desc">Academic background and programme selection</div>
                    </div>
                </div>

                <div class="form-body">
                    <div class="field-grid">

                        <%-- sslcMarks : int sslcMarks --%>
                        <div class="field marks-field" id="field-sslcMarks">
                            <label class="field-label" for="sslcMarks">
                                SSLC Marks <span class="required-star">★</span>
                            </label>
                            <div class="marks-wrap">
                                <input
                                        class="field-input"
                                        type="number"
                                        id="sslcMarks"
                                        name="sslcMarks"
                                        placeholder="e.g. 450"
                                        min="0" max="500"
                                        required
                                />
                                <span class="marks-suffix">/ 500</span>
                            </div>
                            <span class="field-error">Enter valid SSLC marks (0 – 500).</span>
                        </div>

                        <%-- hscMarks : int hscMarks --%>
                        <div class="field marks-field" id="field-hscMarks">
                            <label class="field-label" for="hscMarks">
                                HSC Marks <span class="required-star">★</span>
                            </label>
                            <div class="marks-wrap">
                                <input
                                        class="field-input"
                                        type="number"
                                        id="hscMarks"
                                        name="hscMarks"
                                        placeholder="e.g. 550"
                                        min="0" max="600"
                                        required
                                />
                                <span class="marks-suffix">/ 600</span>
                            </div>
                            <span class="field-error">Enter valid HSC marks (0 – 600).</span>
                        </div>

                        <%-- course : String course --%>
                        <div class="field span-2" id="field-course">
                            <label class="field-label" for="course">
                                Course to Enrol <span class="required-star">★</span>
                            </label>
                            <div class="select-wrap">
                                <select class="field-select" id="course" name="course" required>

                                    <option value="" disabled selected>— Select a course —</option>

                                    <optgroup label="Software Development">
                                        <option value="Full-Stack Development">Full-Stack Development (6 Months)</option>
                                        <option value="Mobile Development">Mobile Development – React Native &amp; Flutter (4 Months)</option>
                                    </optgroup>

                                    <optgroup label="Data &amp; AI">
                                        <option value="Data Science and AI">Data Science &amp; Artificial Intelligence (4 Months)</option>
                                        <option value="Machine Learning">Machine Learning Engineering (5 Months)</option>
                                    </optgroup>

                                    <optgroup label="Infrastructure &amp; Security">
                                        <option value="Cloud and DevOps">Cloud &amp; DevOps – AWS / Azure / GCP (3 Months)</option>
                                        <option value="Cyber Security">Cyber Security &amp; Ethical Hacking (5 Months)</option>
                                    </optgroup>

                                    <optgroup label="Design">
                                        <option value="UI/UX Design">UI / UX Design (3 Months)</option>
                                    </optgroup>

                                    <optgroup label="Business Technology">
                                        <option value="Digital Marketing">Digital Marketing &amp; SEO (2 Months)</option>
                                        <option value="Business Analytics">Business Analytics &amp; Tableau (3 Months)</option>
                                    </optgroup>

                                </select>
                            </div>
                            <span class="field-error">Please select a course.</span>
                        </div>

                        <%-- photoUrl : String photoUrl — live URL preview --%>
                        <div class="field span-2" id="field-photoUrl">
                            <label class="field-label" for="photoUrl">
                                Photo URL <span class="required-star">★</span>
                            </label>
                            <div class="photo-row">
                                <div class="photo-preview" id="photoPreview">
                                    <span class="photo-placeholder">🖼</span>
                                    <img id="photoImg" src="" alt="Student photo preview"/>
                                </div>
                                <div class="photo-field-wrap">
                                    <input
                                            class="field-input"
                                            type="url"
                                            id="photoUrl"
                                            name="photoUrl"
                                            placeholder="https://example.com/your-photo.jpg"
                                            oninput="previewPhoto(this.value)"
                                            required
                                    />
                                    <p class="photo-hint">
                                        Paste a direct link to your passport-size photo (JPG / PNG, square preferred).
                                    </p>
                                    <span class="field-error">Please enter a valid photo URL.</span>
                                </div>
                            </div>
                        </div>

                    </div><%-- /field-grid --%>
                </div><%-- /form-body --%>

                <div class="form-actions">
                    <button type="button" class="btn btn-outline" onclick="goToSection(1)">
                        ← Back
                    </button>
                    <button type="submit" class="btn btn-primary">
                        Submit Application
                        <span class="btn-icon">✓</span>
                    </button>
                </div>

            </div><%-- /section-2 --%>

        </div><%-- /form-card --%>
    </form>

</div><%-- /page --%>

<div class="toast" id="toast">
    <span class="toast-dot"></span>
    Application submitted — we'll be in touch soon!
</div>

<%-- ══════════════════════════════════
     JAVASCRIPT
══════════════════════════════════ --%>
<script>
    /* ── Section navigation ──────────────────────────────── */
    function goToSection(n) {
        document.querySelectorAll('.form-section').forEach(s => s.classList.remove('visible'));
        document.querySelectorAll('.step').forEach(s => s.classList.remove('active'));
        document.getElementById('section-' + n).classList.add('visible');
        document.getElementById('tab-'     + n).classList.add('active');
        window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    /* ── Live photo preview ──────────────────────────────── */
    function previewPhoto(url) {
        const img = document.getElementById('photoImg');
        const ph  = document.querySelector('.photo-placeholder');
        const box = document.getElementById('photoPreview');
        if (!url) { img.style.display = 'none'; ph.style.display = ''; return; }
        img.onload  = () => { img.style.display = 'block'; ph.style.display = 'none';
            box.style.borderColor = 'rgba(201,162,39,.45)'; };
        img.onerror = () => { img.style.display = 'none';  ph.style.display = '';
            box.style.borderColor = 'rgba(224,90,90,.45)'; };
        img.src = url;
    }

    /* ── Section 1 validation before advancing ───────────── */
    function validateAndNext() {
        const textRules = [
            { id: 'name',             msg: 'Please enter your full name.',         ok: v => v.trim().length > 1 },
            { id: 'age',              msg: 'Enter a valid age (15 – 60).',         ok: v => +v >= 15 && +v <= 60 },
            { id: 'email',            msg: 'Enter a valid email address.',         ok: v => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v) },
            { id: 'number',           msg: 'Enter a valid phone number.',          ok: v => /^[0-9+\s\-]{7,15}$/.test(v) },
            { id: 'bloodGroup',       msg: 'Please select your blood group.',      ok: v => v !== '' },
            { id: 'location',         msg: 'Please enter your location.',          ok: v => v.trim().length > 1 },
            { id: 'parentName',       msg: 'Please enter parent / guardian name.', ok: v => v.trim().length > 1 },
            { id: 'emergencyContact', msg: 'Enter a valid emergency contact.',     ok: v => /^[0-9+\s\-]{7,15}$/.test(v) },
        ];

        let allValid = true;

        textRules.forEach(rule => {
            const el      = document.getElementById(rule.id);
            const wrapper = document.getElementById('field-' + rule.id);
            const errEl   = wrapper && wrapper.querySelector('.field-error');
            const val     = el ? el.value : '';

            if (!rule.ok(val)) {
                allValid = false;
                wrapper && wrapper.classList.add('has-error');
                if (errEl) { errEl.textContent = rule.msg; errEl.style.display = 'block'; }
            } else {
                wrapper && wrapper.classList.remove('has-error');
                if (errEl) errEl.style.display = 'none';
            }
        });

        /* Gender radio */
        const gChecked = document.querySelector('input[name="gender"]:checked');
        const gErr     = document.getElementById('genderError');
        if (!gChecked) { allValid = false; gErr.style.display = 'block'; }
        else           { gErr.style.display = 'none'; }

        if (allValid) {
            document.getElementById('tab-1').classList.add('done');
            goToSection(2);
        }
    }

    /* ── Live error clear on input ───────────────────────── */
    document.querySelectorAll('.field-input, .field-select').forEach(el => {
        el.addEventListener('input', () => {
            const w = el.closest('.field');
            if (w && w.classList.contains('has-error')) {
                w.classList.remove('has-error');
                const err = w.querySelector('.field-error');
                if (err) err.style.display = 'none';
            }
        });
    });
</script>

</body>
</html>
