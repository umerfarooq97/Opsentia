<?php

use Illuminate\Support\Facades\Route;

// Home Page
Route::get('/', function () {
    return view('pages.home');
});

// About Page
Route::get('/about', function () {
    return view('pages.about');
});

// Contact Page
Route::get('/contact', function () {
    return view('pages.contact');
});
