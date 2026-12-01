<div class="sidebar d-flex flex-column shadow" id="appSidebar">

    <div class="sidebar-header d-flex align-items-center justify-content-between">
        <div class="d-flex align-items-center gap-2">
            <div class="sidebar-logo-icon">
                <i class="bi {{ auth()->user()->studentProfile && !auth()->user()->can('dashboard.view') ? 'bi-mortarboard-fill' : (auth()->user()->teacherProfile && !auth()->user()->can('offerings.manage') ? 'bi-person-workspace' : 'bi-grid-1x2-fill') }}"></i>
            </div>
            <h4 class="mb-0">{{ auth()->user()->studentProfile && !auth()->user()->can('dashboard.view') ? 'Student Portal' : (auth()->user()->teacherProfile && !auth()->user()->can('offerings.manage') ? 'Teacher Panel' : 'Dashboard') }}</h4>
        </div>

        <button type="button" class="btn-close-sidebar d-lg-none" id="sidebarCloseBtn" aria-label="Close sidebar">
            <i class="bi bi-x-lg"></i>
        </button>
    </div>

    <ul class="nav nav-pills flex-column gap-2 px-3 flex-grow-1">

        @can('dashboard.view')
            @if (!auth()->user()->can('offerings.view-assigned') || auth()->user()->can('offerings.manage'))
                <li class="nav-item">
                    <a href="{{ route('dashboardView') }}"
                        class="sidebar-link nav-link {{ request()->is('dashboard*') ? 'active' : '' }}">
                        <i class="bi bi-grid-1x2-fill me-2 fs-5"></i>
                        <span class="fw-bold">Dashboard</span>
                    </a>
                </li>
            @endif
        @endcan

        @include('layouts.partials.sidebar-teaching')
        @if (auth()->user()->studentProfile)
            @canany(['student.profile.view-own', 'student.courses.view-own', 'student.attendance.view-own',
                'student.assessments.view-own', 'student.result.view-own', 'student.fees.view-own', 'notifications.view-own'])
                <li class="nav-item">
                    <details class="sidebar-group" @if (request()->is('student-portal*')) open @endif>
                        <summary class="sidebar-link">
                            <i class="bi bi-mortarboard me-2 fs-5" aria-hidden="true"></i>
                            <span>Student Portal</span>
                            <i class="bi bi-chevron-down sidebar-group-arrow" aria-hidden="true"></i>
                        </summary>
                        <ul class="sidebar-submenu">
                            @include('student-portal.partials.navigation')
                        </ul>
                    </details>
                </li>
            @endcanany
        @endif

        @can('students.manage')
            @php
                $pendingAdmissionsCount = \App\Models\Admission\AdmissionApplication::where('status', 'pending')->count();
            @endphp
            <li class="nav-item">
                <details class="sidebar-group" @if (request()->is('dashboard/admissions*')) open @endif>
                    <summary class="sidebar-link">
                        <i class="bi bi-person-lines-fill me-2 fs-5"></i>
                        <span>Admissions</span>
                        @if($pendingAdmissionsCount > 0)
                            <span class="badge rounded-pill bg-danger ms-auto me-1" style="font-size: 0.72rem;">{{ $pendingAdmissionsCount }}</span>
                        @endif
                        <i class="bi bi-chevron-down sidebar-group-arrow"></i>
                    </summary>
                    <ul class="sidebar-submenu">
                        <li>
                            <a href="{{ route('admissions.admin.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('admissions.admin.index')])>
                                <i class="bi bi-card-checklist" aria-hidden="true"></i>
                                <span>Online Applications</span>
                                @if($pendingAdmissionsCount > 0)
                                    <span class="badge rounded-pill bg-danger ms-auto" style="font-size: 0.68rem;">{{ $pendingAdmissionsCount }}</span>
                                @endif
                            </a>
                        </li>
                        <li>
                            <a href="{{ route('admissions.admin.inquiries') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('admissions.admin.inquiries')])>
                                <i class="bi bi-chat-left-dots" aria-hidden="true"></i>
                                <span>Website Inquiries</span>
                            </a>
                        </li>
                    </ul>
                </details>
            </li>
        @endcan

        @canany(['students.manage', 'enrollments.view'])
            <li class="nav-item">
                <details class="sidebar-group" @if (request()->is('student', 'student/*', 'students', 'students/*', 'enrollment*')) open @endif>
                    <summary class="sidebar-link">
                        <i class="bi bi-mortarboard me-2 fs-5"></i>
                        <span>Students</span>
                        <i class="bi bi-chevron-down sidebar-group-arrow"></i>
                    </summary>
                    <ul class="sidebar-submenu">
                        @can('students.manage')
                            <li>
                                <a href="{{ route('allStudents') }}" @class(['sidebar-sublink', 'active' => request()->is('student', 'student/*', 'students', 'students/*')])>
                                    <i class="bi bi-people-fill" aria-hidden="true"></i>
                                    <span>All Students</span>
                                </a>
                            </li>
                        @endcan
                        @can('enrollments.view')
                            <li>
                                <a href="{{ route('allEnrollments') }}" @class(['sidebar-sublink', 'active' => request()->is('enrollment*')])>
                                    <i class="bi bi-journal-bookmark" aria-hidden="true"></i>
                                    <span>Semester Enrollments</span>
                                </a>
                            </li>
                        @endcan
                    </ul>
                </details>
            </li>
        @endcanany

        @can('teachers.manage')
            <li class="nav-item">
                <a href="{{ route('allTeachers') }}"
                    class="sidebar-link nav-link {{ request()->is('teacher*') ? 'active' : '' }}">
                    <i class="bi bi-person-badge me-2 fs-5"></i>
                    <span>Teachers</span>
                </a>
            </li>
        @endcan

        @include('layouts.partials.sidebar-academic')

        @canany(['assessments.review', 'results.view-all'])
            <li class="nav-item">
                <details class="sidebar-group" @if (request()->is('result*') || request()->routeIs('academic.assessment-reviews.*')) open @endif>
                    <summary class="sidebar-link">
                        <i class="bi bi-window-stack me-2 fs-5"></i>
                        <span>Exams &amp; Results</span>
                        <i class="bi bi-chevron-down sidebar-group-arrow"></i>
                    </summary>
                    <ul class="sidebar-submenu">
                        @can('assessments.review')
                            <li>
                                <a href="{{ route('academic.assessment-reviews.index') }}" @class([
                                    'sidebar-sublink',
                                    'active' => request()->routeIs('academic.assessment-reviews.*'),
                                ])>
                                    <i class="bi bi-clipboard2-check" aria-hidden="true"></i>
                                    <span>Check Teacher Marks</span>
                                </a>
                            </li>
                        @endcan
                        @can('results.view-all')
                            <li>
                                <a href="{{ route('results.moderation.index') }}" @class([
                                    'sidebar-sublink',
                                    'active' => request()->routeIs('results.moderation.*'),
                                ])>
                                    <i class="bi bi-award" aria-hidden="true"></i>
                                    <span>Approve &amp; Publish Results</span>
                                </a>
                            </li>
                            <li>
                                <a href="{{ route('allResults') }}" @class([
                                    'sidebar-sublink',
                                    'active' => request()->routeIs('allResults'),
                                ])>
                                    <i class="bi bi-table" aria-hidden="true"></i>
                                    <span>View Student Results</span>
                                </a>
                            </li>
                        @endcan
                    </ul>
                </details>
            </li>
        @endcanany

        @canany(['fees.manage', 'fees.review'])
            <li class="nav-item">
                <details class="sidebar-group" @if(request()->is('fees*')) open @endif>
                    <summary class="sidebar-link">
                        <i class="bi bi-wallet2 me-2 fs-5"></i>
                        <span>Fees &amp; Payments</span>
                        <i class="bi bi-chevron-down sidebar-group-arrow"></i>
                    </summary>
                    <ul class="sidebar-submenu">
                        @can('fees.manage')
                            <li>
                                <a href="{{ route('fees.structures.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('fees.structures.*')])>
                                    <i class="bi bi-credit-card-2-front" aria-hidden="true"></i>
                                    <span>Fee Structures</span>
                                </a>
                            </li>
                        @endcan
                        @can('fees.review')
                            <li>
                                <a href="{{ route('fees.payments.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('fees.payments.*')])>
                                    <i class="bi bi-receipt-cutoff" aria-hidden="true"></i>
                                    <span>Verify Fee Payments</span>
                                </a>
                            </li>
                        @endcan
                    </ul>
                </details>
            </li>
        @endcanany

        @canany(['reports.view', 'audit.view'])
            <li class="nav-item">
                <details class="sidebar-group" @if (request()->routeIs('academic.reports.*', 'academic.audits.*')) open @endif>
                    <summary class="sidebar-link">
                        <i class="bi bi-file-earmark-bar-graph me-2 fs-5"></i>
                        <span>Reports &amp; Logs</span>
                        <i class="bi bi-chevron-down sidebar-group-arrow"></i>
                    </summary>
                    <ul class="sidebar-submenu">
                        @can('reports.view')
                            <li>
                                <a href="{{ route('academic.reports.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('academic.reports.*')])>
                                    <i class="bi bi-graph-up" aria-hidden="true"></i>
                                    <span>Academic Reports</span>
                                </a>
                            </li>
                        @endcan
                        @can('audit.view')
                            <li>
                                <a href="{{ route('academic.audits.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('academic.audits.*')])>
                                    <i class="bi bi-shield-check" aria-hidden="true"></i>
                                    <span>Activity &amp; Change Logs</span>
                                </a>
                            </li>
                        @endcan
                    </ul>
                </details>
            </li>
        @endcanany

        @can('events.manage')
            <li class="nav-item">
                <a href="{{ route('allEvents') }}"
                    class="sidebar-link nav-link {{ request()->is('event*') ? 'active' : '' }}">
                    <i class="bi bi-calendar-event me-2 fs-5"></i>
                    <span>Campus Events</span>
                </a>
            </li>
        @endcan

        @canany(['users.manage', 'roles.view'])
            <li class="nav-item">
                <details class="sidebar-group" @if (request()->is('users*', 'access-control*')) open @endif>
                    <summary class="sidebar-link">
                        <i class="bi bi-shield-lock me-2 fs-5"></i>
                        <span>Users &amp; Security</span>
                        <i class="bi bi-chevron-down sidebar-group-arrow"></i>
                    </summary>
                    <ul class="sidebar-submenu">
                        @can('users.manage')
                            <li>
                                <a href="{{ route('allUsers') }}" @class(['sidebar-sublink', 'active' => request()->is('users*')])>
                                    <i class="bi bi-people" aria-hidden="true"></i>
                                    <span>User Accounts</span>
                                </a>
                            </li>
                        @endcan
                        @can('roles.view')
                            <li>
                                <a href="{{ route('access.index') }}" @class(['sidebar-sublink', 'active' => request()->is('access-control*')])>
                                    <i class="bi bi-key" aria-hidden="true"></i>
                                    <span>Roles &amp; Permissions</span>
                                </a>
                            </li>
                        @endcan
                    </ul>
                </details>
            </li>
        @endcanany

        <li class="nav-item pt-2 border-top">
            <a href="{{ url('/') }}" target="_blank" class="sidebar-link nav-link">
                <i class="bi bi-globe me-2 fs-5 text-primary"></i>
                <span>University Website</span>
                <i class="bi bi-box-arrow-up-right ms-auto small text-muted"></i>
            </a>
        </li>

    </ul>

    <div class="sidebar-footer mt-auto p-3 ">
        <div class="d-flex align-items-center gap-2">
            <img src="{{ asset('storage/images/' . (auth()->user()->image ?? 'default-user.png')) }}"
                alt="{{ auth()->user()->name ?? 'User' }}" class="sidebar-user-avatar">
            <div class="sidebar-user-info text-truncate">
                <div class="user-name text-truncate">{{ auth()->user()->name ?? 'Guest' }}</div>
                <small class="text-muted text-truncate d-block">{{ auth()->user()->email ?? '' }}</small>
            </div>
        </div>
    </div>

</div>
