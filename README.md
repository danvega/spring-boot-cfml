# CFML on Spring Boot

Render real ColdFusion (`.cfm`) templates inside a Spring Boot app. This is a proof of concept for ColdFusion developers who want a familiar view layer while Spring handles everything else.

It uses the official [BoxLang Spring Boot starter](https://github.com/ortus-boxlang/boxlang-spring-boot-starter) from Ortus. The starter documents BoxLang's `.bxm` templates. This repo shows an undocumented trick: one property switches it to BoxLang's ColdFusion parser.

```properties
boxlang.suffix=.cfm
```

That's it. `<cfoutput>`, `<cfif>`, `<cfloop>`, `<cfset>`, and `#expressions#` all work.

## Requirements

- Java 21+
- Maven (or use your IDE)

## Run it

```bash
mvn spring-boot:run
```

Then open <http://localhost:8500/?name=YourName>.

Yes, port 8500. If you know, you know. (It has been the Adobe ColdFusion built-in server default since ColdFusion MX.)

## How it works

There are only a handful of files, and none of them contain view engine code.

1. **The dependency.** [pom.xml](pom.xml) adds one starter next to `spring-boot-starter-webmvc`:

    ```xml
    <dependency>
        <groupId>io.boxlang</groupId>
        <artifactId>boxlang-spring-boot-starter</artifactId>
        <version>1.0.0</version>
    </dependency>
    ```

    Its auto-configuration registers a `BoxLangViewResolver` and manages an embedded `BoxRuntime`. No annotations, no manual wiring.

2. **The property.** BoxLang picks its parser by file extension. `.bxm` gets the BoxLang parser, `.cfm` gets the CFML parser (BoxLang is backward compatible with CFML). The starter's `boxlang.suffix` property controls which extension view names resolve to. Setting it to `.cfm` in [application.properties](src/main/resources/application.properties) means the resolver finds ColdFusion templates and BoxLang compiles them as ColdFusion.

3. **A plain Spring controller.** [HomeController.java](src/main/java/dev/danvega/cfml/HomeController.java) is standard Spring MVC. It returns the view name `"home"`, which resolves to `classpath:/templates/home.cfm`. Every model attribute is injected into the CFML `variables` scope, so `model.addAttribute("title", ...)` becomes `#title#` in the template.

4. **A real CFML template.** [home.cfm](src/main/resources/templates/home.cfm) uses `<cfoutput>`, `<cfif>`, `<cfloop>`, `<cfset>`, plus built-ins like `encodeForHTML()`, `dateTimeFormat()`, `now()`, and `arrayLen()`. They all work out of the box.

5. **Layouts via `<cfinclude>`.** The page is wrapped classic-CF style: [home.cfm](src/main/resources/templates/home.cfm) includes [layout/header.cfm](src/main/resources/templates/layout/header.cfm) and [layout/footer.cfm](src/main/resources/templates/layout/footer.cfm). Relative include paths resolve from the including template, and includes share the `variables` scope, so the header can render `#title#` from the controller's model. The layout pulls in Tailwind CSS 4 via its browser CDN build (fine for a demo; use the Tailwind CLI for production).

## Gotchas found along the way

- **`##` escaping only applies inside `<cfoutput>`.** A `#` in a plain CSS or HTML block outside `cfoutput` is literal, same as classic CF. Escaping it there prints a double `#`.
- **Date masks are Java patterns, not classic CF masks.** `dateTimeFormat(now(), "h:nn:ss tt")` fails with "Unknown pattern letter: t", and `nn` means nanoseconds. Core BoxLang uses Java `DateTimeFormatter` letters, so write `h:mm:ss a`. The `bx-compat-cfml` module is what restores the old CF masks.
- **BoxLang creates a `.boxlang/` directory** (logs, caches, config) in the working directory at runtime. It is gitignored here.
- **The starter needs Java 21+ and documents Spring Boot 3.4+.** It works on Boot 4 too (see below).

## Spring Boot 4

This app runs on Spring Boot 4.1.0. It started on Boot 3.5.x, and the upgrade was a two-line diff:

1. Bump the parent version to `4.1.0`.
2. Rename `spring-boot-starter-web` to `spring-boot-starter-webmvc` (Boot 4 split auto-configuration into modules and renamed this starter).

The BoxLang starter itself needed no changes, even though its docs only claim Boot 3.4+. Startup logs one harmless warning: the starter's auto-configuration references `WebMvcAutoConfiguration` at its old Boot 3 package location, so Spring ignores that ordering hint on Boot 4. Resolver priority is still controlled by the `boxlang.view-resolver-order` property, and rendering works exactly the same.

## Scope

This is deliberately a view layer only. Spring owns the controllers, data access, security, and dependency injection. There is no `cfquery`, no `Application.cfc`, and no session scope in the templates. Think of it as a migration on-ramp: port a CF app's backend to Spring and keep the templates familiar.

Not yet tested: the `bx-compat-cfml` module for stricter Adobe/Lucee behavior (the date mask gotcha above is exactly what it fixes).

## Links

- [BoxLang](https://boxlang.io/)
- [BoxLang Spring Boot starter](https://github.com/ortus-boxlang/boxlang-spring-boot-starter)
- [BoxLang templating language docs](https://boxlang.ortusbooks.com/boxlang-language/templating-language)
- [CFML compatibility module](https://boxlang.ortusbooks.com/boxlang-framework/modularity/compat-cfml)
