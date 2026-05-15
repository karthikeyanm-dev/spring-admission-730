<%-- ============================================================
     index.jsp  –  Training Institution Landing Page
     Requires: Servlet 3.x+, JSTL 1.2 on classpath
     ============================================================ --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>


<%-- ── Application-scoped defaults (set once in a real app via a Servlet) ── --%>
<c:set var="institutionName"  value="Apex Training Institute"   scope="application" />
<c:set var="tagline"          value="Forge Careers. Shape Futures."  scope="application" />
<c:set var="admissionUrl"     value="/admission"               scope="application" />
<c:set var="currentYear"      value="2025"                     scope="page" />

<%-- Dynamic greeting based on time-of-day (plain Java, no import needed) --%>
<%
    int hour = java.util.Calendar.getInstance().get(java.util.Calendar.HOUR_OF_DAY);
    String greeting = (hour < 12) ? "Good Morning" : (hour < 17) ? "Good Afternoon" : "Good Evening";
    request.setAttribute("greeting", greeting);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>${institutionName} – Professional Training</title>

    <!-- Google Fonts: Display + Body pairing -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet" />

    <style>
        /* ─── Design Tokens ──────────────────────────────────── */
        :root {
            --color-bg:        #0b0e1a;
            --color-surface:   #131729;
            --color-border:    rgba(255,255,255,.08);
            --color-gold:      #c9a227;
            --color-gold-lite: #f0cc6e;
            --color-text:      #e8e6df;
            --color-muted:     #7e8099;
            --color-cta-bg:    #c9a227;
            --color-cta-hover: #f0cc6e;
            --color-cta-text:  #0b0e1a;

            --font-display:    'Playfair Display', Georgia, serif;
            --font-body:       'DM Sans', sans-serif;

            --radius-md:       10px;
            --radius-pill:     999px;

            --shadow-glow:     0 0 60px rgba(201,162,39,.18);
            --shadow-card:     0 4px 32px rgba(0,0,0,.45);

            --transition-std:  .25s ease;
        }

        /* ─── Reset ─────────────────────────────────────────── */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body {
            background: var(--color-bg);
            color: var(--color-text);
            font-family: var(--font-body);
            font-weight: 300;
            line-height: 1.7;
            overflow-x: hidden;
        }
        a { color: inherit; text-decoration: none; }
        img { display: block; max-width: 100%; }

        /* ─── Nav ────────────────────────────────────────────── */
        .nav {
            position: fixed; inset-block-start: 0; inset-inline: 0;
            z-index: 100;
            display: flex; align-items: center; justify-content: space-between;
            padding: 1.25rem 5vw;
            background: rgba(11,14,26,.72);
            backdrop-filter: blur(18px);
            border-bottom: 1px solid var(--color-border);
        }
        .nav-logo {
            font-family: var(--font-display);
            font-size: 1.25rem;
            letter-spacing: .02em;
            color: var(--color-gold-lite);
        }
        .nav-links { display: flex; gap: 2.5rem; }
        .nav-links a {
            font-size: .875rem;
            font-weight: 400;
            color: var(--color-muted);
            transition: color var(--transition-std);
        }
        .nav-links a:hover { color: var(--color-text); }

        /* ─── Hero ───────────────────────────────────────────── */
        .hero {
            position: relative;
            min-height: 100svh;
            display: grid;
            place-items: center;
            padding: 8rem 5vw 5rem;
            overflow: hidden;
        }

        /* Decorative radial glow */
        .hero::before {
            content: '';
            position: absolute;
            inset: 0;
            background:
                    radial-gradient(ellipse 70% 55% at 50% 40%,
                    rgba(201,162,39,.12) 0%,
                    transparent 70%),
                    radial-gradient(ellipse 120% 80% at 50% 100%,
                    rgba(19,23,41,.9) 0%,
                    transparent 60%);
            pointer-events: none;
        }

        /* Animated grid pattern */
        .hero::after {
            content: '';
            position: absolute;
            inset: 0;
            background-image:
                    linear-gradient(var(--color-border) 1px, transparent 1px),
                    linear-gradient(90deg, var(--color-border) 1px, transparent 1px);
            background-size: 60px 60px;
            mask-image: radial-gradient(ellipse 80% 70% at 50% 40%, black 30%, transparent 80%);
            pointer-events: none;
            animation: gridDrift 18s linear infinite;
        }
        @keyframes gridDrift {
            from { background-position: 0 0; }
            to   { background-position: 60px 60px; }
        }

        .hero-inner {
            position: relative;
            z-index: 1;
            max-width: 860px;
            text-align: center;
        }

        /* Greeting badge */
        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: .5rem;
            padding: .35rem 1.1rem;
            border: 1px solid var(--color-border);
            border-radius: var(--radius-pill);
            font-size: .78rem;
            letter-spacing: .12em;
            text-transform: uppercase;
            color: var(--color-gold);
            background: rgba(201,162,39,.07);
            margin-bottom: 1.75rem;
            animation: fadeUp .6s ease both;
        }
        .hero-badge-dot {
            width: 6px; height: 6px;
            border-radius: 50%;
            background: var(--color-gold);
            animation: pulse 2s ease infinite;
        }
        @keyframes pulse {
            0%,100% { opacity:1; transform:scale(1); }
            50%      { opacity:.4; transform:scale(1.5); }
        }

        .hero-title {
            font-family: var(--font-display);
            font-size: clamp(2.8rem, 7vw, 5.5rem);
            font-weight: 900;
            line-height: 1.08;
            letter-spacing: -.02em;
            margin-bottom: 1.5rem;
            animation: fadeUp .7s .1s ease both;
        }
        .hero-title span {
            background: linear-gradient(135deg, var(--color-gold) 0%, var(--color-gold-lite) 60%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero-sub {
            font-size: clamp(1rem, 1.8vw, 1.2rem);
            color: var(--color-muted);
            max-width: 560px;
            margin: 0 auto 2.75rem;
            animation: fadeUp .7s .2s ease both;
        }

        /* ── CTA Button ── */
        .btn-admission {
            display: inline-flex;
            align-items: center;
            gap: .65rem;
            padding: 1rem 2.4rem;
            background: var(--color-cta-bg);
            color: var(--color-cta-text);
            font-family: var(--font-body);
            font-size: 1rem;
            font-weight: 500;
            letter-spacing: .04em;
            border-radius: var(--radius-pill);
            box-shadow: var(--shadow-glow);
            transition:
                    background var(--transition-std),
                    transform var(--transition-std),
                    box-shadow var(--transition-std);
            animation: fadeUp .7s .3s ease both;
            cursor: pointer;
            border: none;
        }
        .btn-admission:hover {
            background: var(--color-cta-hover);
            transform: translateY(-3px);
            box-shadow: 0 0 80px rgba(201,162,39,.35);
        }
        .btn-admission:active { transform: translateY(0); }
        .btn-admission-arrow {
            width: 22px; height: 22px;
            background: rgba(11,14,26,.2);
            border-radius: 50%;
            display: grid; place-items: center;
            font-size: .85rem;
            transition: transform var(--transition-std);
        }
        .btn-admission:hover .btn-admission-arrow { transform: translateX(4px); }

        @keyframes fadeUp {
            from { opacity:0; transform: translateY(24px); }
            to   { opacity:1; transform: translateY(0); }
        }

        /* ─── Stats strip ────────────────────────────────────── */
        .stats {
            position: relative; z-index: 1;
            display: flex; flex-wrap: wrap;
            justify-content: center; gap: 1px;
            margin-top: 5rem;
            border: 1px solid var(--color-border);
            border-radius: var(--radius-md);
            overflow: hidden;
            background: var(--color-border);
            max-width: 700px;
            margin-inline: auto;
            animation: fadeUp .7s .45s ease both;
        }
        .stat {
            flex: 1 1 150px;
            background: var(--color-surface);
            padding: 1.5rem 1.75rem;
            text-align: center;
        }
        .stat-num {
            font-family: var(--font-display);
            font-size: 2rem;
            font-weight: 700;
            color: var(--color-gold-lite);
        }
        .stat-label {
            font-size: .78rem;
            color: var(--color-muted);
            letter-spacing: .08em;
            text-transform: uppercase;
            margin-top: .25rem;
        }

        /* ─── Courses Section ────────────────────────────────── */
        .section {
            padding: 6rem 5vw;
            max-width: 1200px;
            margin-inline: auto;
        }
        .section-eyebrow {
            font-size: .75rem;
            letter-spacing: .18em;
            text-transform: uppercase;
            color: var(--color-gold);
            margin-bottom: .75rem;
        }
        .section-title {
            font-family: var(--font-display);
            font-size: clamp(1.8rem, 3.5vw, 2.8rem);
            font-weight: 700;
            margin-bottom: 3rem;
            max-width: 420px;
        }

        .courses-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 1.25rem;
        }
        .course-card {
            background: var(--color-surface);
            border: 1px solid var(--color-border);
            border-radius: var(--radius-md);
            padding: 2rem;
            transition: border-color var(--transition-std), transform var(--transition-std);
        }
        .course-card:hover {
            border-color: rgba(201,162,39,.4);
            transform: translateY(-4px);
            box-shadow: var(--shadow-card);
        }
        .course-icon {
            font-size: 2rem;
            margin-bottom: 1rem;
        }
        .course-name {
            font-family: var(--font-display);
            font-size: 1.15rem;
            font-weight: 700;
            margin-bottom: .5rem;
        }
        .course-desc {
            font-size: .875rem;
            color: var(--color-muted);
            line-height: 1.65;
        }
        .course-tag {
            display: inline-block;
            margin-top: 1rem;
            padding: .25rem .75rem;
            font-size: .72rem;
            letter-spacing: .08em;
            text-transform: uppercase;
            border-radius: var(--radius-pill);
            background: rgba(201,162,39,.1);
            color: var(--color-gold);
            border: 1px solid rgba(201,162,39,.25);
        }

        /* ─── Footer ─────────────────────────────────────────── */
        .footer {
            border-top: 1px solid var(--color-border);
            padding: 2.5rem 5vw;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 1rem;
        }
        .footer-copy {
            font-size: .8rem;
            color: var(--color-muted);
        }
        .footer-links { display: flex; gap: 1.75rem; }
        .footer-links a {
            font-size: .8rem;
            color: var(--color-muted);
            transition: color var(--transition-std);
        }
        .footer-links a:hover { color: var(--color-gold-lite); }

        /* ─── Responsive ─────────────────────────────────────── */
        @media (max-width: 640px) {
            .nav-links { display: none; }
            .footer { flex-direction: column; text-align: center; }
        }
    </style>
</head>
<body>

<!-- ══════════════════════════════════
     NAV
══════════════════════════════════ -->
<nav class="nav">
    <div class="nav-logo">${institutionName}</div>
    <div class="nav-links">
        <a href="#courses">Courses</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
        <%-- Render Admission link using EL token --%>
        <a href="${admissionUrl}" style="color:var(--color-gold);">Admission</a>
    </div>
</nav>

<!-- ══════════════════════════════════
     HERO SECTION
══════════════════════════════════ -->
<section class="hero" aria-label="Hero">
    <div class="hero-inner">

        <%-- Dynamic greeting badge using request-scoped EL token --%>
        <div class="hero-badge">
            <span class="hero-badge-dot"></span>
            ${greeting} — Admissions Open
        </div>

        <%-- Headline uses application-scoped tagline token --%>
        <h1 class="hero-title">
            <span>${tagline}</span><br />
            At ${institutionName}
        </h1>

        <p class="hero-sub">
            Industry-led programmes, expert mentors, and real-world projects designed
            to take you from learner to professional.
        </p>

        <%-- PRIMARY CTA — links to ${admissionUrl} EL token --%>
        <a href="${admissionUrl}" class="btn-admission" role="button">
            Click for Admission
            <span class="btn-admission-arrow">→</span>
        </a>

        <!-- Stats strip -->
        <div class="stats">
            <div class="stat">
                <div class="stat-num">15K+</div>
                <div class="stat-label">Alumni</div>
            </div>
            <div class="stat">
                <div class="stat-num">120+</div>
                <div class="stat-label">Courses</div>
            </div>
            <div class="stat">
                <div class="stat-num">94%</div>
                <div class="stat-label">Placement</div>
            </div>
            <div class="stat">
                <div class="stat-num">18 Yrs</div>
                <div class="stat-label">Experience</div>
            </div>
        </div>

    </div>
</section>

<!-- ══════════════════════════════════
     COURSES SECTION
══════════════════════════════════ -->
<main id="courses">
    <div class="section">
        <p class="section-eyebrow">What We Offer</p>
        <h2 class="section-title">Programmes Built for Industry</h2>

        <%-- In a real app these would come from a List<Course> request attribute
             set by a Servlet, then iterated with <c:forEach>.
             Example:  request.setAttribute("courses", courseService.getAll());
        --%>
        <c:set var="courses" value="${courses}" />

        <c:choose>
            <c:when test="${not empty courses}">
                <%-- Dynamic path: iterate server-side course list --%>
                <div class="courses-grid">
                    <c:forEach var="course" items="${courses}">
                        <article class="course-card">
                            <div class="course-icon">${course.icon}</div>
                            <div class="course-name">${course.name}</div>
                            <p class="course-desc">${course.description}</p>
                            <span class="course-tag">${course.duration}</span>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <%-- Static fallback when no server data is injected yet --%>
                <div class="courses-grid">
                    <article class="course-card">
                        <div class="course-icon">💻</div>
                        <div class="course-name">Full-Stack Development</div>
                        <p class="course-desc">Master front-end and back-end technologies with hands-on capstone projects.</p>
                        <span class="course-tag">6 Months</span>
                    </article>
                    <article class="course-card">
                        <div class="course-icon">📊</div>
                        <div class="course-name">Data Science & AI</div>
                        <p class="course-desc">Python, machine learning pipelines, and real datasets from Day 1.</p>
                        <span class="course-tag">4 Months</span>
                    </article>
                    <article class="course-card">
                        <div class="course-icon">🔐</div>
                        <div class="course-name">Cyber Security</div>
                        <p class="course-desc">Ethical hacking, network defence, and industry certifications covered in depth.</p>
                        <span class="course-tag">5 Months</span>
                    </article>
                    <article class="course-card">
                        <div class="course-icon">☁️</div>
                        <div class="course-name">Cloud & DevOps</div>
                        <p class="course-desc">AWS, Azure, Docker, Kubernetes — the full modern deployment stack.</p>
                        <span class="course-tag">3 Months</span>
                    </article>
                    <article class="course-card">
                        <div class="course-icon">🎨</div>
                        <div class="course-name">UI / UX Design</div>
                        <p class="course-desc">Figma, design systems, and user-research techniques used by top product teams.</p>
                        <span class="course-tag">3 Months</span>
                    </article>
                    <article class="course-card">
                        <div class="course-icon">📱</div>
                        <div class="course-name">Mobile Development</div>
                        <p class="course-desc">Build native and cross-platform apps with React Native and Flutter.</p>
                        <span class="course-tag">4 Months</span>
                    </article>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</main>

<!-- ══════════════════════════════════
     FOOTER
══════════════════════════════════ -->
<footer class="footer">
    <%-- Uses fmt tag to output copyright year alongside application-scoped name token --%>
    <p class="footer-copy">
        &copy; <fmt:formatNumber value="${currentYear}" pattern="####" /> ${institutionName}.
        All rights reserved.
    </p>
    <nav class="footer-links" aria-label="Footer navigation">
        <a href="#courses">Courses</a>
        <a href="${admissionUrl}">Admission</a>
        <a href="#contact">Contact</a>
    </nav>
</footer>

</body>
</html>

