@extends('academic.layout')
@section('workspace-eyebrow', 'ACADEMIC RECORDS')
@section('heading', 'Semester result moderation')
@section('description', 'Approved teacher marks. Reviewed semester sheets. Controlled publication.')
@section('header-actions')<a class="btn academic-header-btn" href="{{ route('allResults') }}">Results</a><a class="btn academic-header-btn" href="{{ route('results.moderation.index') }}">Moderation queue</a>@endsection
