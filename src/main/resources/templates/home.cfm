<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <cfoutput><title>#title#</title></cfoutput>
    <style>
        body { font-family: -apple-system, sans-serif; max-width: 640px; margin: 4rem auto; padding: 0 1rem; }
        h1 { color: #1a7f37; }
        li { margin: 0.25rem 0; }
    </style>
</head>
<body>
    <cfoutput>
        <h1>#title#</h1>
        <p>Hello, <strong>#encodeForHTML(name)#</strong>! This page is a real
            <code>.cfm</code> template rendered by BoxLang inside Spring Boot.</p>
        <p>Rendered at: #dateTimeFormat(now(), "full")#</p>
    </cfoutput>

    <cfif showDetails>
        <h2>Model data from the Spring controller</h2>
        <ul>
            <cfloop array="#frameworks#" item="fw">
                <cfoutput><li>#fw#</li></cfoutput>
            </cfloop>
        </ul>
    <cfelse>
        <p>Details are hidden.</p>
    </cfif>

    <cfset total = arrayLen(frameworks)>
    <cfoutput><p>Total frameworks: #total#</p></cfoutput>
</body>
</html>
