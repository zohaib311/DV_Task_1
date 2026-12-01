@canany(['departments.manage', 'curriculum.manage', 'terms.manage', 'courses.manage'])
    <li class="nav-item">
        <details class="sidebar-group" @if(request()->is('department*', 'course*') || request()->routeIs('academic.programs.*', 'academic.terms.*', 'academic.curricula.*')) open @endif>
            <summary class="sidebar-link">
                <i class="bi bi-journal-richtext me-2 fs-5" aria-hidden="true"></i>
                <span>Academic</span>
                <i class="bi bi-chevron-down sidebar-group-arrow" aria-hidden="true"></i>
            </summary>
            <ul class="sidebar-submenu">
                @can('departments.manage')
                    <li>
                        <a href="{{ route('allDepartments') }}" @class(['sidebar-sublink', 'active' => request()->is('department*')])>
                            <i class="bi bi-building" aria-hidden="true"></i>
                            <span>Departments</span>
                        </a>
                    </li>
                @endcan
                @can('curriculum.manage')
                    <li>
                        <a href="{{ route('academic.programs.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('academic.programs.*')])>
                            <i class="bi bi-mortarboard" aria-hidden="true"></i>
                            <span>Degree Programs</span>
                        </a>
                    </li>
                @endcan
                @can('terms.manage')
                    <li>
                        <a href="{{ route('academic.terms.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('academic.terms.*')]) @if(request()->routeIs('academic.terms.*')) aria-current="page" @endif>
                            <i class="bi bi-calendar3" aria-hidden="true"></i>
                            <span>Years &amp; Semesters</span>
                        </a>
                    </li>
                @endcan
                @can('courses.manage')
                    <li>
                        <a href="{{ route('allCourses') }}" @class(['sidebar-sublink', 'active' => request()->is('course*')])>
                            <i class="bi bi-book" aria-hidden="true"></i>
                            <span>Subjects &amp; Courses</span>
                        </a>
                    </li>
                @endcan
                @can('curriculum.manage')
                    <li>
                        <a href="{{ route('academic.curricula.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('academic.curricula.*')]) @if(request()->routeIs('academic.curricula.*')) aria-current="page" @endif>
                            <i class="bi bi-diagram-3" aria-hidden="true"></i>
                            <span>Semester Study Plans</span>
                        </a>
                    </li>
                @endcan
            </ul>
        </details>
    </li>
@endcanany

@canany(['sections.manage', 'offerings.manage', 'timetable.manage'])
    <li class="nav-item">
        <details class="sidebar-group" @if(request()->is('section*') || request()->routeIs('academic.teaching-setup.*', 'academic.offerings.*', 'academic.timetable.*')) open @endif>
            <summary class="sidebar-link">
                <i class="bi bi-easel2 me-2 fs-5" aria-hidden="true"></i>
                <span>Classes</span>
                <i class="bi bi-chevron-down sidebar-group-arrow" aria-hidden="true"></i>
            </summary>
            <ul class="sidebar-submenu">
                @can('sections.manage')
                    <li>
                        <a href="{{ route('allSections') }}" @class(['sidebar-sublink', 'active' => request()->is('section*')])>
                            <i class="bi bi-bar-chart-steps" aria-hidden="true"></i>
                            <span>Class Sections</span>
                        </a>
                    </li>
                @endcan
                @can('offerings.manage')
                    <li>
                        <a href="{{ route('academic.teaching-setup.create') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('academic.teaching-setup.*')])>
                            <i class="bi bi-gear-wide-connected" aria-hidden="true"></i>
                            <span>Assign Teachers &amp; Classes</span>
                        </a>
                    </li>
                    <li>
                        <a href="{{ route('academic.offerings.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('academic.offerings.*')]) @if(request()->routeIs('academic.offerings.*')) aria-current="page" @endif>
                            <i class="bi bi-collection-play" aria-hidden="true"></i>
                            <span>Active Class Offerings</span>
                        </a>
                    </li>
                @endcan
                @can('timetable.manage')
                    <li>
                        <a href="{{ route('academic.timetable.index') }}" @class(['sidebar-sublink', 'active' => request()->routeIs('academic.timetable.*')]) @if(request()->routeIs('academic.timetable.*')) aria-current="page" @endif>
                            <i class="bi bi-calendar-week" aria-hidden="true"></i>
                            <span>Class Timetable</span>
                        </a>
                    </li>
                @endcan
            </ul>
        </details>
    </li>
@endcanany