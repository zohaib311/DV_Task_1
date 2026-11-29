# Current Project Overview and Operational Context

**Project:** University Management System / Student Information System / Learning Management System  
**Snapshot date:** 29 November 2026  
**Purpose:** Preserve an accurate, practical overview of the current application so future development can continue without rediscovering the complete system.

> This document describes the current source code at the snapshot date. When this document conflicts with an older phase guide, migration plan, or roadmap, verify the current controllers, services, models, routes, migrations, and automated tests before making a decision.

---

## 1. System Purpose

The project is a Laravel-based university platform that combines:

- A public university website and inquiry system
- Online applicant registration and admissions
- Student Information System (SIS)
- Semester enrollment and academic progression
- Teacher workspace and Learning Management System (LMS)
- Attendance, assessments, marks, and result publication
- Student self-service portal
- Fee structures, invoices, scholarships, and payment review
- Timetable and room scheduling
- Official PDF documents with public verification
- Role-based access control, audit history, and realtime notifications

The central design is **semester-based**. Academic setup produces course offerings; offerings feed student enrollments; teachers teach and assess those enrollments; approved marks produce published results; published results and financial clearance control promotion.

---

## 2. Technology and Runtime Architecture

### Backend

- PHP 8.2+
- Laravel 12
- Eloquent ORM
- MySQL/MariaDB for the local application database
- SQLite/in-memory database support for automated tests
- Spatie Laravel Permission for roles and permissions
- Laravel database notifications
- Laravel Reverb, Echo, and Pusher client compatibility for WebSocket broadcasting
- Database-backed queues and cache in the current environment configuration

### Frontend

- Blade templates
- Bootstrap 5 and Bootstrap Icons
- Tailwind CSS support
- Custom CSS for Admin, Teacher, Student, website, documents, and academic modules
- Vite asset compilation
- Chart.js for dashboard visualizations
- Vanilla JavaScript for live filters, forms, notification updates, and academic workflows

### Documents

- DomPDF for official PDF generation
- Simple QR Code for document verification QR codes
- Verification hashes stored against result and invoice records

### Important runtime processes

For the complete realtime development environment, the application expects:

1. Laravel web server
2. Queue worker/listener
3. Vite development server
4. Laravel Reverb WebSocket server
5. MySQL/MariaDB server

The Composer `dev` script starts the web server, queue listener, logs, Vite, and Reverb together. The database server must still be available separately.

---

## 3. Users, Profiles, Roles, and Workspaces

The system separates a **User login account** from an academic **Student** or **Teacher profile**.

- A `users` record authenticates a person and receives roles and permissions.
- A `students` record stores the student's academic identity and placement.
- A `teachers` record stores the teacher's academic identity.
- Student and teacher profiles may be linked to user accounts through `user_id`.
- A profile can exist without portal access, but portal access requires a linked user account and the correct role/permissions.

### Default roles

#### Super Admin

- Bypasses normal permission checks through `Gate::before`.
- Has complete system access.
- The first account on a fresh installation is assigned this role if no Super Admin exists.

#### Academic Admin

- Manages users, students, teachers, departments, sections, courses, and events.
- Manages academic terms, programs, curricula, course offerings, teaching setup, and timetable.
- Manages enrollments, promotion, results, assessment review, fees, reports, and audits.

#### HOD / Program Coordinator

- Has academic review-oriented access such as courses, enrollment visibility, results, approval, academic history, and audit visibility.
- Department-scoped authorization should always be verified before assuming it is fully enforced everywhere.

#### Teacher

- Accesses only explicitly assigned course offerings.
- Manages attendance, assessments, marks, leaves, LMS content, and course result submission for assigned offerings.
- The teacher workspace deliberately remains scoped even when the account has additional privileges.

#### Student

- Accesses only the linked student's own profile, courses, attendance, assessments, submissions, results, registration, leaves, fees, LMS content, timetable, admit card, and notifications.

#### Applicant

- Uses the pre-enrollment admission workspace.
- Can create and track an admission application before conversion to a student.

### Login routing

After authentication, the system routes the user according to role/profile:

- Linked Student role → Student Portal
- Applicant/application owner → Applicant Dashboard
- Teacher-only academic account → Teacher Workspace
- Admin/academic management account → Admin Dashboard
- Account without a role → Profile Settings with a pending-assignment message

---

## 4. End-to-End Operational Flow

### Phase 1: Public website and inquiry

1. The public home page presents university and program information.
2. A visitor may submit an admission inquiry.
3. Admin staff can review and update inquiry status.
4. A visitor can enter the Admissions Portal to register or log in as an applicant.

### Phase 2: Online admission

1. The applicant creates an account or logs into an existing applicant account.
2. The applicant submits personal, academic, program, admission-type, scholarship, and transfer information.
3. The application receives a unique application number.
4. The applicant can view application status from the applicant dashboard/status workflow.
5. Admin reviews and updates the application status.
6. Admin chooses the final department/program/section and scholarship percentage.
7. Admin enrollment converts the approved application into a student record and links the user account.
8. Lateral/migration admission data creates an associated credit-transfer record.

### Phase 3: Academic foundation

Admin prepares the institution in this order:

1. Departments
2. Academic programs
3. Sections
4. Master course catalog
5. Academic years and teaching terms
6. Semester curricula for each program
7. Curriculum approval
8. Course offerings for the selected term and section
9. Teacher assignments
10. Assessment schemes
11. Timetable rooms, slots, and allocations

An approved curriculum defines what belongs to a semester. A course offering represents the real delivery of a curriculum course in a term, program, department, and section with assigned teachers.

### Phase 4: Semester enrollment

1. Admin creates the first semester enrollment for a student.
2. The system validates student placement, active term, approved curriculum, prepared offerings, assigned teachers, and maximum credit hours.
3. Required courses are handled through the curriculum/offering rules.
4. Enrollment course records store snapshots of code, name, credit hours, total marks, and assessment allocations.
5. Snapshot storage protects historical semesters from future edits to the course catalog.
6. A semester fee invoice is generated when an applicable active fee structure exists.
7. Student and relevant academic users receive notifications.

### Phase 5: Student course registration

After promotion, the new semester placement is created first and the student selects courses from the Student Portal.

- Required/current curriculum offerings are presented according to policy.
- Optional electives and failed-course repeats can be selected when available.
- The total registered load cannot exceed the configured maximum credit hours.
- A course outside the current curriculum must qualify as an allowed repeat/improvement course.
- Registration updates the enrollment course snapshot and fee invoice where permitted.

### Phase 6: Teaching and LMS

For each assigned offering, the teacher can:

- View the scoped class roster
- View the timetable
- Create attendance sessions
- Mark Present, Absent, Late, or Excused attendance
- Create assessments under the approved scheme
- Attach a question/instruction file
- Review student-uploaded submissions
- Enter and release marks
- Submit course results for academic review
- Upload course materials
- Publish class announcements
- Create timed MCQ quizzes
- Review course-specific student leave requests

Students can view/download allowed course content, submit work before deadlines, take quizzes, and see released results.

### Phase 7: Assessment and result workflow

1. Admin approves the course offering's assessment scheme.
2. Teacher creates assessment definitions within the approved limits.
3. Student submits applicable assessments before the deadline.
4. Teacher reviews submissions and saves marks.
5. Teacher releases appropriate marks to students.
6. Teacher submits the course result for review.
7. Academic Admin/HOD reviews course evidence and semester readiness.
8. Result moderation calculates authoritative course outcomes, SGPA, percentage, and CGPA.
9. Authorized staff approve and publish the semester result.
10. Published results become the student's official academic history.
11. Corrections require permissions, a reason, revision checks, and audit evidence.

### Phase 8: Fees and financial approval

1. Admin creates a fee structure for a program and optionally a specific term.
2. The invoice is calculated from fixed charges and registered credit hours.
3. First enrollment may include admission, registration, security, and processing fees.
4. Each normal semester may include enrollment, tuition, and examination fees.
5. Final semester may include the configured convocation fee.
6. An active scholarship reduces only the tuition component.
7. Student sees the invoice and downloads the fee challan.
8. Student submits payment details and proof.
9. Finance/Admin approves or rejects the payment.
10. Partial approved payment leaves the invoice unpaid until the full total is approved.

### Phase 9: Promotion

Promotion is a protected backend operation, not only a UI decision.

Current requirements include:

- The enrollment must be the student's current active enrollment.
- The student must not already be in the final configured semester.
- A published semester result is required when the policy is enabled.
- Pass and Fail semester outcomes may progress according to backlog policy.
- The current semester fee invoice must exist and be fully approved when fee clearance is required.
- Submitted, unpaid, partially paid, rejected, or missing fee invoices block promotion.
- The target term must start after the previous term.
- The selected curriculum must be the next semester's approved curriculum.
- Required classes must be prepared and teacher-assigned.

The promotion page displays the exact blocking reason, including invoice status, approved amount, total, and outstanding balance when applicable.

On successful promotion:

- Previous enrollment changes from `active` to `promoted`.
- A new active enrollment is created for the next semester.
- Student profile semester is updated.
- Failed courses remain available as backlog/repeat offerings.
- Student selects the prepared courses for the new semester.
- A new fee invoice is generated for the new enrollment when applicable.

---

## 5. Academic and Financial Policies

### Grade scale

The configured default grade scale uses a 4.0 system from A to F. The scale is centralized in `config/academic.php` and is processed in descending minimum-percentage order.

### Result calculations

- Course calculations use saved assessment/attendance evidence.
- Semester GPA is credit-hour weighted.
- CGPA incorporates published semester history.
- The current repeat policy is `latest_attempt_replaces_previous`.
- Failed attempts remain part of history, while transcript presentation follows the transcript-specific cleared-course rules.

### Failed courses

- A failed course does not necessarily block semester progression.
- It becomes a backlog/repeat option when an appropriate future offering exists.
- The repeat should use the actual future offering and teacher assignment.

### Assessment deadlines

- Student submission is validated on the backend.
- Expired assessments cannot be bypassed by manually posting a request.

### Credit-hour limit

- The default maximum semester course load is configured as 21 credit hours.
- Backend validation enforces the limit.

### Scholarships

Current supported scholarship behavior includes merit slabs and special quotas.

- Gold merit: 50% tuition waiver at the configured threshold
- Silver merit: 30% tuition waiver
- Bronze merit: 15% tuition waiver
- Need-based, kinship, sports, and faculty/staff ward concessions are configurable
- Discounts apply strictly to tuition, not fixed institutional charges
- Invoice line items show the discount as a negative amount

### Lateral entry / advanced standing

- Regular admission normally begins at Semester 1.
- ADP lateral admission normally enters Semester 5.
- Default transferred credit configuration is 64 credit hours.
- Transferred credits contribute toward degree-completion totals.
- Transferred credits do not enter institutional CGPA unless policy is changed.
- Lateral and regular students can share the same Semester 5 offering, teacher, attendance, LMS, and assessments.

---

## 6. Major Data Relationships

### Identity

- `User` has optional Student and Teacher profiles.
- Roles and permissions belong to User accounts.
- Applicant applications may also belong to a User.

### Academic setup

- Department has Programs and Sections.
- Program belongs to a Department.
- Semester Curriculum belongs to a Program/Department and has Curriculum Courses.
- Course Offering belongs to a term, curriculum course, course, department, program, and section.
- Course Offering has one or more assigned Teachers.

### Student academic history

- Student has many Semester Enrollments.
- Semester Enrollment has many Enrollment Courses.
- Semester Enrollment has one Semester Result.
- Semester Result has many Result Items and Audits.
- Enrollment Course connects the student semester to a real Course Offering and retains historical snapshots.

### Teaching evidence

- Offering has Attendance Sessions and Attendance Records.
- Offering has Assessments, Components, Marks, and Submissions.
- Offering has Course Materials, Announcements, and Quizzes.
- Quiz has Questions and Student Attempts.
- Student Leave Request connects a student, enrollment course/offering, and assigned teacher decision.

### Finance

- Fee Structure belongs to Program and optionally Academic Term.
- Semester Enrollment has one Student Fee Invoice.
- Invoice has many Fee Payments.
- Invoice stores itemized charges, discounts, totals, amount paid, due date, status, and verification hash.

### Lateral transfer

- Student has one optional Student Credit Transfer.
- Credit transfer stores transfer type, prior qualification, transferred credits, admitted semester, and supporting document information.

---

## 7. Portal Capabilities

### Admin portal

- Dashboard and institutional KPIs
- Online admission and inquiry processing
- Users and role assignment
- Students and teachers
- CSV import/export and templates
- Departments, sections, courses, and events
- Programs, curricula, terms, and offerings
- Semester teaching setup
- Timetable management
- Enrollment and promotion
- Assessment scheme/review
- Result moderation/publication
- Fee structure and payment review
- Academic reports and audit viewer
- Official student documents

### Teacher portal

- Assigned course dashboard
- Offerings and rosters
- Attendance
- Assessments, submissions, marks, and result submission
- Course LMS materials and announcements
- MCQ quiz management
- Leave review
- Weekly timetable
- Realtime notifications

### Student portal

- Dashboard and profile
- Courses and course registration
- LMS content, announcements, and quizzes
- Attendance
- Assessments and submissions
- Leave requests
- Results and academic history
- Consolidated transcript
- Fees, payment proof, and challan
- Admit card
- Timetable
- Notifications

### Applicant portal

- Registration/login
- Admission form
- Application status
- Applicant dashboard
- Conversion to student after Admin approval/enrollment

---

## 8. Realtime Notifications

`AcademicUpdateNotification` uses both database and broadcast channels.

- Each authenticated user has a private notification channel.
- Laravel Reverb sends events without frequent polling.
- The notification dropdown maintains a recent scrollable list.
- The unread badge updates immediately.
- The application retains a feed endpoint as a fallback/refresh mechanism.
- Notification targets are scoped to the relevant students, assigned teachers, or academic staff.

Examples include:

- Teacher assigned to a course
- Student added to a roster
- Assessment published or marks released
- Student submission received
- Course result submitted/reviewed
- Semester result published/corrected
- Leave submitted/reviewed
- Fee proof submitted/approved/rejected
- Course registration or promotion completed
- LMS announcement published

---

## 9. Documents and Verification

The current document engine supports:

- Official transcript PDF
- Fee challan PDF
- Admit card PDF
- Admin transcript access
- Student-owned document access
- Public verification route using type and verification hash
- QR code embedded in official documents

### Transcript principles

- Uses officially published academic results.
- Displays semester grouping, course codes, titles, credit hours, marks, grades, grade points, and remarks.
- Handles repeated/cleared attempts according to the configured academic presentation rules.
- Includes transferred/advanced-standing credits for lateral students without incorrectly adding them to institutional CGPA.

### Admit card eligibility

Eligibility is determined by the document service and current policy, including academic/attendance conditions where configured.

---

## 10. UI and Usability Conventions

- Existing purple/lilac theme should remain consistent.
- Admin, Teacher, Student, and website layouts are separate but visually related.
- List pages use live client-side search by context-appropriate fields.
- Search results update while typing without page reload.
- Dynamic row numbers should remain sequential after filtering.
- Tables use responsive wrappers.
- Raw audit JSON should be rendered as readable evidence/differences where supported.
- Important statuses use semantic badges and explanatory text.
- Blocking rules must be visible in the UI, but always enforced again on the backend.

---

## 11. Data Integrity and Security Rules

The following patterns are important and should be preserved:

- Authorization is based on explicit permissions.
- Super Admin bypass is centralized through the application gate.
- Teacher workspace queries are scoped before record lookup.
- Student portal data is always resolved through the linked Student profile.
- Student-owned downloads verify ownership.
- Academic snapshots protect history from later catalog changes.
- Published results use moderation, revision checks, locks, and audits.
- State-changing academic operations use transactions and row locks where needed.
- Server-side calculation is authoritative; browser values must not be trusted.
- Course offering, curriculum, and enrollment duplicates are validated.
- Assessment submissions enforce deadline and ownership rules.
- Payment approval recalculates approved totals from payment records.
- Promotion eligibility is revalidated during the POST operation.
- Notification redirect URLs are validated before redirecting.
- Uploaded files are validated by type/size and served through authorized endpoints where required.

---

## 12. Main Route Areas

Important route groups include:

- `/` — public university website
- `/admissions/*` — applicant lifecycle
- `/dashboard/*` — Admin dashboard and admission management
- `/student/*` — Admin student management and CSV operations
- `/teacher/*` — Admin teacher management and CSV operations
- `/academic/*` — terms, programs, curricula, offerings, teaching setup, timetable, reports, and audits
- `/enrollment/*` — semester enrollment and promotion
- `/teaching/*` — Teacher workspace, attendance, assessments, LMS, leaves, and timetable
- `/student-portal/*` — Student self-service portal
- `/result/*` and `/result/moderation/*` — result creation, review, publication, and correction
- `/fees/*` — Admin finance management
- `/notifications/*` — account notification center
- `/verify/document/{type}/{hash}` — public document verification

Each route group should continue to use authentication, ownership, scoped workspace checks, and explicit permissions as appropriate.

---

## 13. Automated Test Coverage

The repository contains extensive feature tests covering:

- Access control and workspace isolation
- Academic setup and offering constraints
- Semester enrollment and promotion
- Fee clearance promotion gate
- Attendance workflow
- Assessment creation, submission, review, and marks
- Result calculations, moderation, publication, and corrections
- Student and Teacher portals
- Leave workflow
- LMS materials, announcements, and quizzes
- Timetable clash prevention
- Official document/PDF generation
- Lateral entry and transferred credits
- Scholarships and fee calculations
- CSV imports/exports
- Public website and online admissions
- Operational tampering/security cases

The README reports an older successful run of 183 tests with 1,236 assertions. The current repository contains approximately 208 test methods/attributes, so the documented count should be refreshed after the next full green test run.

Recommended verification commands:

```powershell
php artisan test
npm run build
php artisan route:list
php artisan view:cache
composer validate --no-check-publish
```

---

## 14. Current Repository and Environment Notes

At this snapshot:

- The active Git branch is `semester-wise-results`.
- Tracked source files were clean during the overview.
- `dv_task_1.sql` existed as an untracked database dump and was deliberately left untouched.
- The local MySQL connection at `127.0.0.1:3306` was unavailable during the review, so live database contents and migration status were not verified.
- Laravel reported PHP 8.2.28, Laravel 12.69.3, local environment, debug enabled, Asia/Karachi timezone, Reverb broadcasting, database cache/queue, and cached views.

### Documentation drift to remember

Some older documents describe earlier implementation boundaries and are no longer fully accurate. In particular:

- Fee management is implemented even if an older guide says it is not.
- Transcript, challan, and admit-card PDFs are implemented.
- Timetable and LMS features are implemented.
- Public admissions, scholarships, lateral entry, and CSV import/export were added after several older phase guides.
- Test totals in older documentation do not match the present test source count.

Current code and tests should take priority over historical roadmap statements.

---

## 15. Future Development Checklist

Before adding or changing a feature:

1. Identify which actor owns the operation.
2. Add or reuse an explicit permission.
3. Scope every query to the actor's allowed student, teacher, offering, program, or department.
4. Decide whether the data is live operational data or an immutable historical snapshot.
5. Define valid statuses and transitions.
6. Enforce the rule in a service/controller transaction, not only in Blade or JavaScript.
7. Add database constraints and rollback-safe migrations when schema changes are needed.
8. Send relevant realtime/database notifications.
9. Add audit evidence for sensitive academic or financial changes.
10. Add focused feature tests for success, unauthorized access, tampering, duplicate requests, and invalid state transitions.
11. Verify desktop and mobile UI without replacing the existing visual theme.
12. Update this overview and the main README when the delivered behavior materially changes.

---

## 16. Current Source-of-Truth Priority

When investigating behavior, use this order:

1. Automated tests
2. Services containing business rules
3. Controllers and authorization checks
4. Models, relationships, casts, and migrations
5. Route middleware and permissions
6. Current Blade/JavaScript interface
7. README and this overview
8. Older phase plans and roadmaps

This order prevents outdated documentation from overriding implemented and tested behavior.

