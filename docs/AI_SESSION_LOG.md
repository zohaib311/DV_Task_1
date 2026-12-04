# AI session log and handoff

Read **Current context** and the newest relevant entry before continuing a task. The entries before 2026-12-01 were reconstructed from available conversation context, Git history and repository files. Their dates and commit references identify project milestones. They summarize outcomes and decisions so work can continue across chats and model changes.

## Current context

- **Project:** University management portal built with Laravel 12, PHP, Blade, Vite and MySQL. The local app runs at `http://localhost:8001` via `composer run dev` after the database service is started. The Composer script also launches Vite, the queue listener and Reverb for live notifications. [Startup instructions](../README.md#step-8-start-local-servers)
- **Workflow:** Set up department, program, section, term, courses and teacher accounts. Approve the curriculum, prepare class offerings and their schemes, and set the timetable and fees. Convert an applicant or add a student, create semester enrollment, run teaching and assessments, clear fees, publish results, then promote into a later teaching term. [Operator guide in Roman Urdu](how-to-run/UNIVERSITY_WORKFLOW_A_TO_Z.md)
- **Access:** A login account and an academic profile are separate records. A teacher or student needs the right role and a linked profile. Teacher access follows assigned offerings. Student access follows their own enrollment. HOD approval and result publication are separate permissions. [Role definitions](../database/seeders/AccessControlSeeder.php)
- **Academic rules:** A curriculum is the plan for a semester. An offering is that course as taught in a specific term, section and program. The normal first enrollment includes required offerings. Promotion creates the next active placement, then the student chooses prepared courses in **Course Registration**. A previously failed course can carry forward with its linked teacher when eligible. The default load limit is 21 credit hours. Promotion requires a published current-semester result and, by default, a fully approved invoice for that enrollment. A failed course can remain as backlog while the student progresses. [Enrollment rules](../app/Services/AcademicEnrollmentService.php)
- **Results and finance:** Student submissions have server-enforced deadlines. Assessment marks release, course review and semester publication are separate steps. Transcript rows show published cleared courses and label cleared repeats. The default CGPA policy counts the latest published attempt for a course. A fee invoice uses registered credits, fixed charges and any active tuition scholarship. Payment approval applies against the invoice balance. [Assessment workflow](../app/Services/Assessment/AssessmentWorkflow.php), [Result moderation](../app/Services/Result/ResultModerationService.php), [Fee calculation](../app/Services/Fee/FeeInvoiceService.php)
- **UI and documentation preferences:** Retain the existing purple theme and make targeted improvements within the requested panel. Reuse its existing components for links, forms, tables, icons, dropdowns and feedback. The student portal uses the sidebar for navigation. For the operator walkthrough, the user asked for simple language and an ordered example. The guide uses Roman Urdu and keeps the on-screen labels in English.
- **Data and checks:** The user explicitly asked to preserve the existing database during the walkthrough work. Keep seeds, resets and imports out of documentation or handoff tasks. For code changes, confirm the effective test connection before running tests that refresh data. The repository PHPUnit configuration specifies SQLite in memory. [Test configuration](../phpunit.xml)

## Where to look first

| Work area | Entry points |
| --- | --- |
| Accounts, admissions and public site | [Web routes](../routes/web.php), [Auth controller](../app/Http/Controllers/Auth/AuthController.php), [Admission controllers](../app/Http/Controllers/Admission), [Admissions tests](../tests/Feature/Admissions) |
| Curriculum, classes, timetable and enrollment | [Academic controllers](../app/Http/Controllers/Academic), [Enrollment service](../app/Services/AcademicEnrollmentService.php), [Enrollment tests](../tests/Feature/StudentSemesterEnrollmentTest.php), [Academic tests](../tests/Feature/Academic) |
| Teaching, attendance, assessments, leave and LMS | [Teacher routes](../routes/teaching.php), [Teaching controllers](../app/Http/Controllers/Teaching), [Student portal routes](../routes/student-portal.php), [Student portal tests](../tests/Feature/StudentPortal) |
| Results, transcript, challan and admit card | [Result moderation routes](../routes/result-moderation.php), [Result moderation service](../app/Services/Result/ResultModerationService.php), [PDF service](../app/Services/Documents/DocumentPdfService.php), [Document tests](../tests/Feature/Documents) |
| Fees, scholarships and payment review | [Fee routes](../routes/fees.php), [Invoice service](../app/Services/Fee/FeeInvoiceService.php), [Payment review controller](../app/Http/Controllers/Fee/FeePaymentController.php), [Fee tests](../tests/Feature/FeeManagementTest.php) |
| Notifications, CSV and UI | [Broadcast channels](../routes/channels.php), [Notification client](../resources/js/live-notifications.js), [CSV service](../app/Services/CsvImportExportService.php), [Blade views](../resources/views), [Page styles](../public/css) |

For more detail use the [current project overview](CURRENT_PROJECT_OVERVIEW.md). Earlier phase plans describe the project at the time they were written. Use their examples with the current routes, code and tests when details differ.

## Session history

### 2026-12-01 — Sidebar labels, grouping, step-by-step order, clean layout and A-to-Z guide

- **Request:** Read `AGENTS.md` and `docs/AI_SESSION_LOG.md`, rename sidebar items in plain non-technical language, group/order every admin module into clear dropdown sections by operational sequence, remove the redundant horizontal `.academic-tabs` button bar, and update `docs/how-to-run/UNIVERSITY_WORKFLOW_A_TO_Z.md` to match the new sidebar names and order.
- **Outcome:** Reorganized [main sidebar](../resources/views/sidebar.blade.php) and [academic sidebar](../resources/views/layouts/partials/sidebar-academic.blade.php) into ordered dropdowns without changing routes or permissions (`Dashboard`, `Admissions`, `Students`, `Teachers`, `Academic`, `Classes`, `Exams & Results`, `Fees & Payments`, `Reports & Logs`, `Campus Events`, `Users & Security`, `University Website`), and updated [teaching sidebar](../resources/views/layouts/partials/sidebar-teaching.blade.php) and [student portal navigation](../resources/views/student-portal/partials/navigation.blade.php). Removed the duplicate `.academic-tabs` bar from [academic layout](../resources/views/academic/layout.blade.php), [audit viewer](../resources/views/academic/audits/index.blade.php), [academic reports](../resources/views/academic/reports/index.blade.php), and [result moderation layout](../resources/views/results/moderation/layout.blade.php). Updated every menu path and screen reference in [the A-to-Z guide](how-to-run/UNIVERSITY_WORKFLOW_A_TO_Z.md).
- **Verification:** Ran `TeacherPanelTest`, `StudentPortalTest`, `AccessControlTest`, and `OnlineAdmissionsWorkflowTest` (39 passed, 237 assertions), `AcademicSetupTest`, `ProgramAcademicFlowTest`, `ResultModerationTest`, and `OperationalHardeningTest` (39 passed, 401 assertions), and verified no stale sidebar menu names remain in `UNIVERSITY_WORKFLOW_A_TO_Z.md`.
- **Open:** No pending work for this step.

### 2026-12-01 — AI handoff and ongoing session log

- **Request:** Create one repository file for session summaries, backfill recent AI work and make the handoff usable when changing models.
- **Outcome:** Created this log with a current snapshot, code and test pointers, and historical entries. Root [AGENTS.md](../AGENTS.md) directs future coding agents to read it at the start and record their work before finishing.
- **Verification:** Checked the history against Git and current source, and checked the Markdown links and working-tree scope. This was a documentation session.
- **Open:** No specific next feature was requested. When resuming work, check the active request and current working tree.

### 2026-11-29 to 2026-11-30 — Project overview and A-to-Z operator workflow

- **Request:** Read the project and write a beginner-friendly walkthrough in `docs/how-to-run`, starting with a hypothetical empty installation while preserving the real database.
- **Outcome:** The [overview](CURRENT_PROJECT_OVERVIEW.md) records the roles, relationships, policies and runtime. The [A-to-Z guide](how-to-run/UNIVERSITY_WORKFLOW_A_TO_Z.md) follows an example student through 20 ordered steps, with the actor, menu, expected outcome, troubleshooting and a practice checklist. Git milestone `192131f` includes both documents.
- **Verification:** The documentation turn checked all 20 headings in order, the six table-of-contents links and the README startup link. The overview recorded that live MySQL was unavailable during its review. Use a fresh environment check when live behavior matters.

### 2026-11-17 to 2026-11-20 — Public site, CSV and online admissions

- Added the public university website and inquiry flow, plus CSV templates, import and export for Students and Teachers. Use the lists to check added or skipped records and verify any required portal links separately. Git `cd6a33c`, `33f51f0`.
- Added applicant registration and sign-in, application status, admin review and conversion to a student. The converted account can link to the Student profile. Creating that profile and enrolling the student in a teaching term are separate actions. Git `6f8a7ed`.
- **Test pointers:** [Admissions workflow](../tests/Feature/Admissions/OnlineAdmissionsWorkflowTest.php), [CSV import/export](../tests/Feature/ImportExportTest.php), [public site](../tests/Feature/UniversityWebsiteTest.php).

### 2026-11-10 to 2026-11-13 — Lateral entry, scholarships and panel refinements

- Added ADP and migration placement with transfer records. Online conversion places lateral applicants in Semester 5. Existing matching term and section offerings are shared with regular students. Verified transfer credits count toward earned credits, with institutional CGPA based on institutional course results. Git `d2681c1`, `69d6b09`.
- Added scholarship settings and tuition discounts on invoices. Fixed institutional charges retain their configured amounts. Git `d276f0b`.
- Refined live search, row numbering, dashboard, navbar and sidebar across panels. Relevant commits include `b45206e`, `60a7dbb`, `c6406c9`, `d6e3420`.
- **Test pointers:** [Lateral entry](../tests/Feature/Academic/LateralEntryTransferTest.php), [Fee management](../tests/Feature/FeeManagementTest.php).

### 2026-10-29 to 2026-11-05 — PDFs, timetable and LMS

- Added downloadable transcript, fee challan and admit card PDFs through the document service, plus document verification. The transcript PDF uses A4 portrait. The admit card uses active enrollment, fee status and an attendance eligibility check. Git `badfa0c`, `4558b35`.
- Added room and term time slots, class scheduling, teacher and student timetables, and checks for timetable clashes. Git `05f48f8`.
- Added course materials, announcements and timed MCQs, with linked assessment scores where configured. Git `d00d367` includes LMS and quiz test files. Historical test execution for this milestone is unverified.
- **Test pointers:** [PDFs](../tests/Feature/Documents/DocumentPdfGenerationTest.php), [Timetable](../tests/Feature/Academic/TimetableSchedulingTest.php), [Course LMS](../tests/Feature/Teaching/CourseLmsTest.php), [Online quiz](../tests/Feature/StudentPortal/OnlineQuizTest.php).

### 2026-10-21 to 2026-10-26 — Student transcript, fees and promotion clearance

- Added the consolidated student transcript and simplified its browser print layout. User requested a clear semester-grouped table in portrait format, with failed attempts omitted from transcript rows and cleared repeats labeled. Later PDF work added a dedicated download. Git `be60dd9`, `e2abf9a`.
- Added admin fee structures, student invoices and proof submission, and payment review. The receipt upload starts the review. The invoice reaches **Approved** after the full amount is approved. Added promotion blocking reasons for pending, missing or incomplete current-semester clearance. Git `4f04372`, `008062a`.
- Added list search for Students, Enrollments, Teachers, Courses, Events, Departments and Sections, using fields relevant to each screen. Git `5cddd81`, `9df3191`, `4036a03`.
- **Follow-up context:** Reading **Fees & Payments** can regenerate an unpaid invoice. The invoice summary may reset its paid amount after a partial approval even though approved payment records remain. The A-to-Z guide documents checking payment history. No fix was requested in the documentation turn. [Invoice service](../app/Services/Fee/FeeInvoiceService.php), [Payment review](../app/Http/Controllers/Fee/FeePaymentController.php)

### 2026-10-09 to 2026-10-20 — Panel UI, leave and result presentation

- Enhanced Student, Teacher and Admin surfaces within the existing theme. Made audit before/after evidence readable, surfaced locked scheme status in the course offering list, and improved result modals so semester history opens course details on demand, with an all-courses view. Git `e2c3939`, `d7b1add`, `52e1688`, `84aa16b`, `5679e54`, `d756461`.
- Added course-specific leave requests. The assigned teacher receives the request and approves or rejects it. The student receives the decision. The teacher records attendance separately. Git `1d05ca0`.
- Updated Student Results & History with degree progress, CGPA, passed credits and backlog details alongside published semester results. Git `3570437`. [Student portal tests](../tests/Feature/StudentPortal/StudentPortalTest.php)

### 2026-10-05 to 2026-10-08 — Student portal, backlogs, submissions and live notifications

- Implemented Student Portal and the registration flow for a promoted student, including available backlog repeats. The carry-forward rule can reuse a prior linked teacher in a new term if a suitable offering is absent. Git `89a45b8`, `196201c`.
- Added teacher question attachments, student answer uploads, teacher marks release and server-side deadline enforcement. Git `8ca3c9e`, `c864e84`.
- Replaced frequent notification polling with Reverb broadcasting after users saw repeated HTTP 429 responses. Notifications are stored, broadcast to private user channels and shown in a scrollable dropdown. Git `1c1f40c`, `e2d94c1`. [Operational tests](../tests/Feature/Academic/OperationalHardeningTest.php)

### 2026-09-29 to 2026-10-02 — Semester foundation and controlled results

- Established semester-wise enrollment, promotion and results, roles and permissions, approved curricula, term-specific teaching assignments, attendance sessions, assessment schemes and independent moderation/publication. Git milestones include `b11e2e4`, `55cbb34`, `50adbdc`, `eefb8ec`, `ca94908`, `bc9366d`, `4bd7ee6`, `e9c6036`.
- The key operational chain is approved curriculum → prepared class → enrollment → teacher evidence → reviewer approval → official publication. Result and audit records preserve the evidence used at the time. [Assessment tests](../tests/Feature/Assessment/AssessmentWorkflowTest.php), [Result moderation tests](../tests/Feature/Result/ResultModerationTest.php)

## Entry template

Add new entries immediately below **Session history**, newest first. For historical entries use commit dates or indicate when a date is approximate. Summarize the work in a few lines and link the files a future session will need.

```markdown
### YYYY-MM-DD — Short task title

- **Request:** What the user asked for and any constraints that matter later.
- **Outcome:** What changed or what was found, with file or commit references.
- **Verification:** Checks run and their outcome, including any relevant unverified behavior.
- **Open:** Pending work, a decision needed from the user, or no pending work.
```
