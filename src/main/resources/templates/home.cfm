<cfinclude template="layout/header.cfm">

<cfoutput>
    <h1 class="text-3xl font-bold tracking-tight text-emerald-800">#title#</h1>
    <p class="mt-4 text-lg leading-relaxed">Hello, <strong>#encodeForHTML(name)#</strong>!
        This page is a real <code class="rounded bg-slate-200 px-1 py-0.5 font-mono text-base">.cfm</code>
        template rendered by BoxLang inside Spring Boot, wrapped in a layout via
        <code class="rounded bg-slate-200 px-1 py-0.5 font-mono text-base">&lt;cfinclude&gt;</code>
        and styled with Tailwind CSS.</p>
    <p class="mt-2 text-sm text-slate-500">Rendered at: #dateTimeFormat(now(), "full")#</p>
</cfoutput>

<cfif showDetails>
    <h2 class="mt-10 text-xl font-semibold">Model data from the Spring controller</h2>
    <ul class="mt-4 space-y-2">
        <cfloop array="#frameworks#" item="fw">
            <cfoutput>
                <li class="flex items-center gap-2 rounded-lg border border-slate-200 bg-white px-4 py-2 shadow-sm">
                    <span class="h-2 w-2 rounded-full bg-emerald-500"></span>#fw#
                </li>
            </cfoutput>
        </cfloop>
    </ul>
<cfelse>
    <p class="mt-10 text-slate-500">Details are hidden.</p>
</cfif>

<cfset total = arrayLen(frameworks)>
<cfoutput><p class="mt-6 text-sm font-medium text-slate-600">Total frameworks: #total#</p></cfoutput>

<cfinclude template="layout/footer.cfm">
