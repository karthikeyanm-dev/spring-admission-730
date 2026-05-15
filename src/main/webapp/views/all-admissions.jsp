<%-- ============================================================
     success.jsp  —  Admissions List
     View name: mv.setViewName("success")

     Expected ModelAndView attribute:
       ${admissions}  →  List<StudentAdmission>

     Each StudentAdmission field used:
       name, age, gender, email, number,
       parentName, emergencyContact, bloodGroup, location,
       sslcMarks, hscMarks, course, photoUrl
     ============================================================ --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admissions List — ${institutionName}</title>

    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;900&family=DM+Sans:wght@300;400;500&display=swap"
          rel="stylesheet"/>

    <style>
        /* ─── Design Tokens ─────────────────────────────────── */
        :root {
            --bg:           #0b0e1a;
            --surface:      #131729;
            --surface-2:    #1a1e33;
            --surface-3:    #1f2440;
            --border:       rgba(255,255,255,.07);
            --border-hover: rgba(201,162,39,.35);
            --gold:         #c9a227;
            --gold-lite:    #f0cc6e;
            --text:         #e8e6df;
            --muted:        #7e8099;
            --placeholder:  #3e4257;
            --success:      #5abd8c;
            --error:        #e05a5a;
            --warn:         #e09c3a;

            --font-display: 'Playfair Display', Georgia, serif;
            --font-body:    'DM Sans', sans-serif;

            --r-sm:   6px;
            --r-md:   10px;
            --r-lg:   16px;
            --r-pill: 999px;

            --shadow: 0 8px 40px rgba(0,0,0,.5);
            --glow:   0 0 40px rgba(201,162,39,.12);
            --t:      .22s ease;
        }

        /* ─── Reset ─────────────────────────────────────────── */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body {
            background: var(--bg);
            color: var(--text);
            font-family: var(--font-body);
            font-weight: 300;
            line-height: 1.6;
            min-height: 100vh;
        }
        a { color: inherit; text-decoration: none; }

        /* ─── Nav ────────────────────────────────────────────── */
        .nav {
            position: sticky; top: 0; z-index: 200;
            display: flex; align-items: center; justify-content: space-between;
            padding: 1rem 5vw;
            background: rgba(11,14,26,.9);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid var(--border);
        }
        .nav-logo {
            font-family: var(--font-display);
            font-size: 1.1rem; color: var(--gold-lite);
        }
        .nav-back {
            font-size: .82rem; color: var(--muted);
            transition: color var(--t);
        }
        .nav-back:hover { color: var(--gold-lite); }

        /* ─── Page Shell ─────────────────────────────────────── */
        .page {
            max-width: 1100px;
            margin: 0 auto;
            padding: 3rem 5vw 6rem;
        }

        /* ─── Page Header ────────────────────────────────────── */
        .page-header {
            display: flex; align-items: flex-end;
            justify-content: space-between; flex-wrap: wrap;
            gap: 1.25rem;
            margin-bottom: 2.5rem;
        }
        .header-left {}
        .page-eyebrow {
            font-size: .7rem; letter-spacing: .18em;
            text-transform: uppercase; color: var(--gold);
            margin-bottom: .5rem;
        }
        .page-title {
            font-family: var(--font-display);
            font-size: clamp(1.7rem, 3.5vw, 2.4rem);
            font-weight: 900; line-height: 1.1;
        }
        .page-title span {
            background: linear-gradient(135deg, var(--gold), var(--gold-lite));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        /* Count badge */
        .count-badge {
            display: inline-flex; align-items: center; gap: .5rem;
            padding: .5rem 1.1rem;
            background: rgba(201,162,39,.08);
            border: 1px solid rgba(201,162,39,.2);
            border-radius: var(--r-pill);
            font-size: .82rem; color: var(--gold);
        }
        .count-badge strong { font-weight: 600; color: var(--gold-lite); }

        /* ─── Search / Filter Bar ────────────────────────────── */
        .toolbar {
            display: flex; gap: .85rem; flex-wrap: wrap;
            margin-bottom: 1.75rem;
        }
        .search-wrap {
            position: relative; flex: 1; min-width: 220px;
        }
        .search-icon {
            position: absolute; left: .9rem; top: 50%;
            transform: translateY(-50%);
            color: var(--muted); font-size: .9rem; pointer-events: none;
        }
        .search-input {
            width: 100%;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--r-md);
            padding: .65rem 1rem .65rem 2.5rem;
            color: var(--text); font-family: var(--font-body);
            font-size: .88rem; outline: none;
            transition: border-color var(--t);
        }
        .search-input::placeholder { color: var(--placeholder); }
        .search-input:focus { border-color: var(--border-hover); }

        .filter-select {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--r-md);
            padding: .65rem 2.2rem .65rem 1rem;
            color: var(--text); font-family: var(--font-body);
            font-size: .88rem; outline: none; cursor: pointer;
            -webkit-appearance: none; appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='10' height='6'%3E%3Cpath d='M0 0l5 6 5-6z' fill='%237e8099'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right .75rem center;
            transition: border-color var(--t);
        }
        .filter-select:focus  { border-color: var(--border-hover); }
        .filter-select option { background: #1a1e33; }

        /* ─── Table Card ─────────────────────────────────────── */
        .table-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--r-lg);
            overflow: hidden;
            box-shadow: var(--shadow);
        }

        /* ─── Table Header ───────────────────────────────────── */
        .tbl-head {
            display: grid;
            grid-template-columns: 56px 1fr 130px 160px 110px 120px;
            gap: 0;
            padding: .75rem 1.5rem;
            background: var(--surface-2);
            border-bottom: 1px solid var(--border);
        }
        .tbl-head-cell {
            font-size: .68rem; font-weight: 500;
            text-transform: uppercase; letter-spacing: .1em;
            color: var(--muted);
            padding: 0 .5rem;
        }
        .tbl-head-cell:last-child { text-align: right; }

        /* ─── Admission Row ──────────────────────────────────── */
        .admission-row {
            border-bottom: 1px solid var(--border);
            transition: background var(--t);
        }
        .admission-row:last-child { border-bottom: none; }
        .admission-row.open { background: var(--surface-2); }

        /* Summary row (always visible) */
        .row-summary {
            display: grid;
            grid-template-columns: 56px 1fr 130px 160px 110px 120px;
            align-items: center;
            padding: 1rem 1.5rem;
            cursor: pointer;
            transition: background var(--t);
            user-select: none;
        }
        .row-summary:hover { background: rgba(255,255,255,.025); }
        .admission-row.open .row-summary { background: rgba(201,162,39,.04); }

        /* Avatar */
        .cell-avatar {
            width: 38px; height: 38px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--border);
            background: var(--surface-3);
            display: flex; align-items: center; justify-content: center;
            font-size: 1rem; color: var(--muted);
            overflow: hidden;
            transition: border-color var(--t);
        }
        .admission-row.open .cell-avatar { border-color: var(--gold); }
        .cell-avatar img { width: 100%; height: 100%; object-fit: cover; }

        /* Name + email stacked */
        .cell-name-wrap { padding: 0 .5rem; min-width: 0; }
        .cell-name {
            font-size: .92rem; font-weight: 500;
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
        }
        .cell-sub {
            font-size: .75rem; color: var(--muted);
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
        }

        /* Generic cell */
        .cell { padding: 0 .5rem; font-size: .88rem; color: var(--muted); }

        /* Course pill */
        .course-pill {
            display: inline-block;
            padding: .2rem .75rem;
            border-radius: var(--r-pill);
            font-size: .72rem; font-weight: 500;
            letter-spacing: .04em;
            background: rgba(201,162,39,.1);
            border: 1px solid rgba(201,162,39,.2);
            color: var(--gold-lite);
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
            max-width: 145px;
        }

        /* View Details button */
        .btn-view {
            display: inline-flex; align-items: center; gap: .4rem;
            padding: .42rem 1rem;
            border-radius: var(--r-pill);
            font-family: var(--font-body); font-size: .78rem; font-weight: 500;
            background: transparent;
            border: 1px solid var(--border);
            color: var(--muted); cursor: pointer;
            transition: all var(--t);
            margin-left: auto;
        }
        .btn-view:hover  {
            border-color: var(--border-hover);
            color: var(--gold-lite);
            background: rgba(201,162,39,.06);
        }
        .admission-row.open .btn-view {
            border-color: var(--border-hover);
            color: var(--gold-lite);
            background: rgba(201,162,39,.08);
        }
        .btn-view-icon {
            display: inline-block;
            transition: transform var(--t);
            font-style: normal;
        }
        .admission-row.open .btn-view-icon { transform: rotate(180deg); }

        /* ─── Expanded Detail Panel ──────────────────────────── */
        .row-detail {
            max-height: 0;
            overflow: hidden;
            transition: max-height .4s cubic-bezier(.4,0,.2,1);
        }
        .admission-row.open .row-detail { max-height: 800px; }

        .detail-inner {
            padding: 1.5rem 1.5rem 1.75rem;
            border-top: 1px solid var(--border);
            display: grid;
            grid-template-columns: 100px 1fr;
            gap: 1.5rem 2rem;
        }

        /* Photo */
        .detail-photo {
            width: 100px; height: 120px;
            border-radius: var(--r-md);
            object-fit: cover;
            border: 2px solid rgba(201,162,39,.25);
            background: var(--surface-3);
            display: flex; align-items: center; justify-content: center;
            font-size: 2.2rem; color: var(--muted);
            overflow: hidden;
            grid-row: 1 / 3;
        }
        .detail-photo img { width: 100%; height: 100%; object-fit: cover; }

        /* Two-column detail sections */
        .detail-sections {
            display: flex; flex-direction: column; gap: 1.5rem;
        }

        .detail-section-title {
            font-size: .68rem; font-weight: 500;
            text-transform: uppercase; letter-spacing: .12em;
            color: var(--gold); margin-bottom: .75rem;
            padding-bottom: .4rem;
            border-bottom: 1px solid var(--border);
        }

        .detail-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: .85rem 2rem;
        }

        .detail-field {}
        .detail-label {
            font-size: .68rem; text-transform: uppercase;
            letter-spacing: .1em; color: var(--muted);
            margin-bottom: .2rem;
        }
        .detail-value {
            font-size: .9rem; font-weight: 400; color: var(--text);
        }

        /* Marks progress bar */
        .marks-bar-wrap { margin-top: .35rem; }
        .marks-bar-track {
            height: 4px; border-radius: 2px;
            background: var(--border);
            overflow: hidden;
        }
        .marks-bar-fill {
            height: 100%; border-radius: 2px;
            background: linear-gradient(90deg, var(--gold), var(--gold-lite));
            transition: width .6s ease .1s;
        }
        .marks-pct {
            font-size: .7rem; color: var(--muted); margin-top: .25rem;
        }

        /* Blood group badge */
        .blood-badge {
            display: inline-block;
            padding: .15rem .7rem;
            border-radius: var(--r-pill);
            font-size: .78rem; font-weight: 600;
            background: rgba(224,90,90,.12);
            border: 1px solid rgba(224,90,90,.3);
            color: #e05a5a;
        }

        /* ─── Empty State ────────────────────────────────────── */
        .empty-state {
            padding: 5rem 2rem;
            text-align: center;
            display: none;
        }
        .empty-state.visible { display: block; }
        .empty-icon { font-size: 3rem; margin-bottom: 1rem; opacity: .4; }
        .empty-msg  { font-size: .9rem; color: var(--muted); }

        /* ─── No Data (JSTL) ─────────────────────────────────── */
        .no-data {
            padding: 5rem 2rem;
            text-align: center;
        }
        .no-data-icon { font-size: 3rem; opacity: .35; margin-bottom: 1rem; }
        .no-data-msg  { color: var(--muted); font-size: .9rem; }

        /* ─── Responsive ─────────────────────────────────────── */
        @media (max-width: 760px) {
            .tbl-head { display: none; }
            .row-summary {
                grid-template-columns: 44px 1fr auto;
                grid-template-rows: auto auto;
                gap: .35rem .75rem;
                padding: 1rem;
            }
            .cell-avatar { grid-row: 1 / 3; }
            .cell-name-wrap { grid-column: 2; }
            .cell { display: none; }
            .cell-course { display: block; grid-column: 2; grid-row: 2; padding: 0; }
            .cell-action { grid-column: 3; grid-row: 1 / 3;
                display: flex; align-items: center; }

            .detail-inner {
                grid-template-columns: 1fr;
            }
            .detail-photo { grid-row: unset; width: 72px; height: 88px; }
        }
    </style>
</head>
<body>

<%-- ── Nav ─────────────────────────────────────────────────── --%>
<nav class="nav">
    <div class="nav-logo">${institutionName}</div>
    <a href="${admissionUrl}" class="nav-back">← New Admission</a>
</nav>

<%-- ── Page ──────────────────────────────────────────────────── --%>
<div class="page">
    <%-- Page header + count --%>
    <div class="page-header">
        <div class="header-left">
            <p class="page-eyebrow">Dashboard</p>
            <h1 class="page-title">Student <span>Admissions</span></h1>
        </div>
        <div class="count-badge">
            <strong>${admissions.size()}</strong> total applications
        </div>
    </div>

    <%-- Toolbar: live search + course filter --%>
    <div class="toolbar">
        <div class="search-wrap">
            <span class="search-icon">⌕</span>
            <input
                    class="search-input"
                    type="text"
                    id="searchInput"
                    placeholder="Search by name, email, location…"
                    oninput="filterRows()"
            />
        </div>
        <select class="filter-select" id="courseFilter" onchange="filterRows()">
            <option value="">All Courses</option>
            <option value="Full-Stack Development">Full-Stack Development</option>
            <option value="Mobile Development">Mobile Development</option>
            <option value="Data Science and AI">Data Science &amp; AI</option>
            <option value="Machine Learning">Machine Learning</option>
            <option value="Cloud and DevOps">Cloud &amp; DevOps</option>
            <option value="Cyber Security">Cyber Security</option>
            <option value="UI/UX Design">UI/UX Design</option>
            <option value="Digital Marketing">Digital Marketing</option>
            <option value="Business Analytics">Business Analytics</option>
        </select>
    </div>

    <%-- Table card --%>
    <div class="table-card">

        <%-- Column headings --%>
        <div class="tbl-head">
            <div class="tbl-head-cell"></div>
            <div class="tbl-head-cell">Student</div>
            <div class="tbl-head-cell">Blood Group</div>
            <div class="tbl-head-cell">Course</div>
            <div class="tbl-head-cell">Location</div>
            <div class="tbl-head-cell"></div>
        </div>

        <%-- ══════════════════════════════════════
             Iterate List<StudentAdmission>
             Attribute name: ${admissions}
        ══════════════════════════════════════ --%>
        <c:choose>

            <c:when test="${not empty admissions}">

                <c:forEach var="s" items="${admissions}" varStatus="loop">

                    <%-- Each row has a unique id driven by varStatus.index --%>
                    <div
                            class="admission-row"
                            id="row-${loop.index}"
                            data-name="${s.getName()}"
                            data-email="${s.email}"
                            data-location="${s.location}"
                            data-course="${s.course}"
                    >

                            <%-- ── Summary Row (click to expand) ── --%>
                        <div class="row-summary" onclick="toggleRow(${loop.index})">

                                <%-- Avatar: show photo if photoUrl exists --%>
                            <div class="cell-avatar">
                                <c:choose>
                                    <c:when test="${not empty s.photoUrl}">
                                        <img
                                                src="${s.photoUrl}"
                                                alt="${s.name}"
                                                onerror="this.style.display='none';this.nextElementSibling.style.display='flex'"
                                        />
                                    </c:when>
                                    <c:otherwise>👤</c:otherwise>
                                </c:choose>
                            </div>

                                <%-- Name + email --%>
                            <div class="cell-name-wrap">
                                <div class="cell-name">${s.name}</div>
                                <div class="cell-sub">${s.email}</div>
                            </div>

                                <%-- Blood group --%>
                            <div class="cell">
                                <span class="blood-badge">${s.bloodGroup}</span>
                            </div>

                                <%-- Course pill --%>
                            <div class="cell cell-course">
                                <span class="course-pill" title="${s.course}">${s.course}</span>
                            </div>

                                <%-- Location --%>
                            <div class="cell">${s.location}</div>

                                <%-- View Details toggle --%>
                            <div class="cell cell-action" style="display:flex;justify-content:flex-end">
                                <button
                                        class="btn-view"
                                        type="button"
                                        aria-expanded="false"
                                        id="btn-${loop.index}"
                                >
                                    View Details
                                    <i class="btn-view-icon">▾</i>
                                </button>
                            </div>

                        </div><%-- /row-summary --%>

                            <%-- ── Expanded Detail Panel ── --%>
                        <div class="row-detail" id="detail-${loop.index}">
                            <div class="detail-inner">

                                    <%-- Photo panel --%>
                                <div class="detail-photo">
                                    <c:choose>
                                        <c:when test="${not empty s.photoUrl}">
                                            <img src="${s.photoUrl}" alt="${s.name} photo"
                                                 onerror="this.parentElement.textContent='🖼'"/>
                                        </c:when>
                                        <c:otherwise>🖼</c:otherwise>
                                    </c:choose>
                                </div>

                                    <%-- Detail sections --%>
                                <div class="detail-sections">

                                        <%-- Section A: Personal --%>
                                    <div>
                                        <div class="detail-section-title">Personal Details</div>
                                        <div class="detail-grid">

                                            <div class="detail-field">
                                                <div class="detail-label">Full Name</div>
                                                <div class="detail-value">${s.name}</div>
                                            </div>

                                            <div class="detail-field">
                                                <div class="detail-label">Age</div>
                                                <div class="detail-value">${s.age} yrs</div>
                                            </div>

                                            <div class="detail-field">
                                                <div class="detail-label">Gender</div>
                                                <div class="detail-value">${s.gender}</div>
                                            </div>

                                            <div class="detail-field">
                                                <div class="detail-label">Blood Group</div>
                                                <div class="detail-value">
                                                    <span class="blood-badge">${s.bloodGroup}</span>
                                                </div>
                                            </div>

                                            <div class="detail-field">
                                                <div class="detail-label">Mobile</div>
                                                <div class="detail-value">${s.number}</div>
                                            </div>

                                            <div class="detail-field">
                                                <div class="detail-label">Email</div>
                                                <div class="detail-value">${s.email}</div>
                                            </div>

                                            <div class="detail-field">
                                                <div class="detail-label">Location</div>
                                                <div class="detail-value">${s.location}</div>
                                            </div>

                                            <div class="detail-field">
                                                <div class="detail-label">Parent / Guardian</div>
                                                <div class="detail-value">${s.parentName}</div>
                                            </div>

                                            <div class="detail-field">
                                                <div class="detail-label">Emergency Contact</div>
                                                <div class="detail-value">${s.emergencyContact}</div>
                                            </div>

                                        </div>
                                    </div>

                                        <%-- Section B: Educational --%>
                                    <div>
                                        <div class="detail-section-title">Educational Details</div>
                                        <div class="detail-grid">

                                            <div class="detail-field">
                                                <div class="detail-label">Course</div>
                                                <div class="detail-value">
                                                    <span class="course-pill">${s.course}</span>
                                                </div>
                                            </div>

                                                <%-- SSLC with progress bar — max 500 --%>
                                            <div class="detail-field">
                                                <div class="detail-label">SSLC Marks</div>
                                                <div class="detail-value">${s.sslcMarks} / 500</div>
                                                <div class="marks-bar-wrap">
                                                    <div class="marks-bar-track">
                                                        <div
                                                                class="marks-bar-fill"
                                                                style="width:${(s.sslcMarks / 500.0) * 100}%"
                                                        ></div>
                                                    </div>
                                                    <div class="marks-pct">
                                                        <fmt:formatNumber
                                                                value="${(s.sslcMarks / 500.0) * 100}"
                                                                maxFractionDigits="1"
                                                        />%
                                                    </div>
                                                </div>
                                            </div>

                                                <%-- HSC with progress bar — max 600 --%>
                                            <div class="detail-field">
                                                <div class="detail-label">HSC Marks</div>
                                                <div class="detail-value">${s.hscMarks} / 600</div>
                                                <div class="marks-bar-wrap">
                                                    <div class="marks-bar-track">
                                                        <div
                                                                class="marks-bar-fill"
                                                                style="width:${(s.hscMarks / 600.0) * 100}%"
                                                        ></div>
                                                    </div>
                                                    <div class="marks-pct">
                                                        <fmt:formatNumber
                                                                value="${(s.hscMarks / 600.0) * 100}"
                                                                maxFractionDigits="1"
                                                        />%
                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                    </div>

                                </div><%-- /detail-sections --%>
                            </div><%-- /detail-inner --%>
                        </div><%-- /row-detail --%>

                    </div><%-- /admission-row --%>

                </c:forEach>

                <%-- Empty state shown by JS when search/filter matches nothing --%>
                <div class="empty-state" id="emptyState">
                    <div class="empty-icon">🔍</div>
                    <p class="empty-msg">No admissions match your search.</p>
                </div>

            </c:when>

            <%-- No data at all from controller --%>
            <c:otherwise>
                <div class="no-data">
                    <div class="no-data-icon">📋</div>
                    <p class="no-data-msg">No admission records found.</p>
                </div>
            </c:otherwise>

        </c:choose>

    </div><%-- /table-card --%>

</div><%-- /page --%>

<%-- ══════════════════════════════════
     JAVASCRIPT
══════════════════════════════════ --%>
<script>
    /* ── Toggle expand / collapse ──────────────────────────── */
    function toggleRow(index) {
        const row = document.getElementById('row-'    + index);
        const btn = document.getElementById('btn-'    + index);
        const isOpen = row.classList.contains('open');

        /* Collapse all other open rows */
        document.querySelectorAll('.admission-row.open').forEach(r => {
            r.classList.remove('open');
            const b = r.querySelector('.btn-view');
            if (b) { b.textContent = ''; b.innerHTML = 'View Details <i class="btn-view-icon">▾</i>'; b.setAttribute('aria-expanded', 'false'); }
        });

        /* Toggle clicked row */
        if (!isOpen) {
            row.classList.add('open');
            btn.innerHTML = 'Hide Details <i class="btn-view-icon">▾</i>';
            btn.setAttribute('aria-expanded', 'true');

            /* Scroll row into view with a small offset */
            setTimeout(() => {
                row.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
            }, 80);
        }
    }

    /* ── Live search + course filter ───────────────────────── */
    function filterRows() {
        const query  = document.getElementById('searchInput').value.toLowerCase().trim();
        const course = document.getElementById('courseFilter').value.toLowerCase();
        const rows   = document.querySelectorAll('.admission-row');
        let   visible = 0;

        rows.forEach(row => {
            const name     = (row.dataset.name     || '').toLowerCase();
            const email    = (row.dataset.email    || '').toLowerCase();
            const location = (row.dataset.location || '').toLowerCase();
            const rowCourse= (row.dataset.course   || '').toLowerCase();

            const matchSearch = !query  || name.includes(query) || email.includes(query) || location.includes(query);
            const matchCourse = !course || rowCourse.includes(course);

            if (matchSearch && matchCourse) {
                row.style.display = '';
                visible++;
            } else {
                row.style.display = 'none';
                row.classList.remove('open'); /* collapse hidden rows */
            }
        });

        const empty = document.getElementById('emptyState');
        if (empty) empty.classList.toggle('visible', visible === 0);
    }
</script>

</body>
</html>
