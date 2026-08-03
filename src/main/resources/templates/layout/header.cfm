<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <cfoutput><title>#title#</title></cfoutput>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>
<body class="min-h-screen bg-slate-50 text-slate-900 antialiased">
<header class="bg-emerald-700 text-white shadow">
    <nav class="mx-auto flex max-w-3xl items-center justify-between px-4 py-4">
        <cfoutput><a href="/" class="text-lg font-semibold tracking-tight">#title#</a></cfoutput>
        <span class="text-sm text-emerald-100">port 8500, obviously</span>
    </nav>
</header>
<main class="mx-auto max-w-3xl px-4 py-10">
