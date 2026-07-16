# Through the Coding Glass — Series & Booklet 2 Project Brief

## Series overview

**Series title:** Through the Coding Glass
**Series concept:** Named for the Alice in Wonderland sense of stepping
through a looking glass into a deeper world — each booklet takes the reader
further in, where things get stranger, more interesting, and more powerful
the deeper you go.

**Series tagline / positioning:** *Beyond the Prompt* — in a world where
generative AI can produce working code on demand, this series teaches what
AI cannot: the internal model needed to understand what that code is
actually doing, judge whether it is correct, and know what to ask for in
the first place.

---

## The booklets

### Booklet 1: *Through the Coding Glass*
*"The moment of crossing over"*

Foundations. Computer science and software engineering concepts explored
through small, self-contained coding exercises. The student crosses from
"I can write a loop" to "I understand what a computer is actually doing
with data." Ends with Huffman encoding and a test suite — understanding
as the destination.

→ See `booklet-01/PROJECT_BRIEF.md` for full details.

---

### Booklet 2: *Curiouser and Curiouser*
*"Every layer we add reveals another layer beneath it"*

A single continuous application built across 14 sessions, going deeper at
every step. The student starts with a CLI tool and a custom file format,
and ends with a deployed web application where the CLI and web interface
share the same data layer. The CS and SWE concepts emerge from the problems
that building it exposes — not front-loaded as theory.

**The Alice reference:** Alice's line when things keep getting stranger and
more interesting. Appropriate because each session in this booklet ends
with "and now we have a new problem" — the arc is one of compounding
discovery, not a checklist of topics.

→ Full details below.

---

### Booklet 3: *We're All Mad Here*
*"Production systems are chaotic and that's normal — here's how you
navigate it"*

**Status: title confirmed, content to be scoped separately.**

The Cheshire Cat line, reframed as a production-readiness booklet.
Candidate topics: validation, authentication, data migration, logging and
observability, error handling at scale, rate limiting, security basics.
These are the "what happens when the real world hits your application"
topics deliberately deferred from Booklet 2.

Audience: students who have completed Booklets 1 and 2 and want to take
something they built into a more serious state.

---

## Booklet 2: *Curiouser and Curiouser* — Full Brief

### What this booklet is

A project-driven booklet, deliberately different in character from
Booklet 1. Where Booklet 1 is concept-driven (each session exists to
illuminate a specific CS idea, the exercise is the means), Booklet 2 is
project-driven (one continuous application is built across all sessions,
and concepts emerge from the problems that building it exposes).

The coaching structure adapts slightly: the "what this opens up" beat
becomes less "here is a new idea" and more "here is a problem our
application now has that we need to solve." The concept is a consequence
of the work, not the reason for it.

**The payoff:** the student ends Booklet 2 with a deployed, working,
multi-interface application — a CLI tool and a web app sharing the same
database, running on a real server. Booklet 1 ends with understanding;
Booklet 2 ends with something shipped. Name this contrast explicitly in
the preface.

---

### The application

A small app managing a collection of entities — e.g. recipes, a music
collection, sporting results, information about trees. The domain is
chosen by the student (or coach) at the start and stays consistent
throughout all 14 sessions.

**Writing approach:** pick one concrete domain for the booklet's worked
examples (suggest: recipes — universally relatable, naturally has a few
entities: Recipe, Ingredient, Category) and note at the start that the
student can substitute their own. Abstract examples are harder to follow
than concrete ones even when the concept is domain-agnostic.

The application should have 2–3 entities — enough to make data
relationships interesting, not so many that schema design becomes the
focus.

---

### Session format

Same four-beat structure as Booklet 1:

1. **Review** — look at the previous session's work together
2. **Alternatives** — other ways it could have been done, better or worse
3. **What this opens up** — the new problem the current state of the app
   exposes; the hook for this session's concept
4. **New task** — the next step in building the application

### Task notation (same as Booklet 1)
- **Bold** = primary task
- Normal = alternative
- *Italic* = extension

---

### The session table

| # | Session | Key concepts | Notes |
|---|---|---|---|
| 1 | **Build a CLI app with a custom binary or text file format for storing the collection**; same app but storing as a flat CSV manually (no library); *add a second entity and handle the relationship in the file format* | CLI design, custom file formats, data representation decisions, the cost of inventing your own format | Domain chosen here and fixed for the booklet. The pain of the custom format is deliberate — it motivates everything that follows. Don't hide the awkwardness. |
| 2 | **Identify what breaks in the custom format and replace it with a standard format (JSON first, then discuss CSV and XML as alternatives)**; same migration but to CSV with manual parsing; *write a converter that reads the old custom format and outputs JSON — i.e. the migration problem* | serialisation, why standards exist, format tradeoffs (human-readable vs compact vs structured), the cost of custom formats made concrete | The student should feel the relief of JSON after the custom format. That emotional contrast is the lesson. |
| 3 | **Build a hand-rolled index (dict of field → list of record IDs) on top of the JSON store, then search by ingredient / artist / team**; same but index multiple fields; *measure search time with and without the index on a larger generated dataset and explain why* | indexing, why search over a file is slow, dict as index structure, tradeoff between write cost and read speed | Connects back to Booklet 1 Session 12 (dict as cache) — same idea, different application. Name that callback. |
| 4 | **Migrate the collection from JSON file to SQLite: design a schema, write the migration script, rewrite the CLI to query the database**; same but design the schema differently (denormalised vs normalised) and discuss tradeoffs; *add a second table and a JOIN query* | relational databases, schema design, SQL basics, what a database buys over a file, migration as a concept | The migration from Session 2's JSON format to a database is the primary task — the student writes the actual conversion. Schema design decisions should be made explicitly, not assumed. |
| 5 | **Build a simple socket server that accepts connections and serves recipe data; build a matching client**; same but client sends a query and server filters before responding; *handle the case where the server crashes mid-response* | client-server architecture, raw sockets, what a protocol is (you're inventing one), the request-response pattern | Deliberately low-level — the student invents a tiny protocol. The awkwardness of this is the point. Sets up Session 8 (HTTP as a solved version of this problem). |
| 6 | **Demonstrate the concurrency problem: two clients connect simultaneously and corrupt the data — make this visible and reproducible**; same but with a file-based store to show the problem is not database-specific; *try naive locking and show how it can deadlock* | concurrency, race conditions, why shared mutable state is dangerous, the limits of "just add a lock" | The student should be able to see the corruption happen, not just be told it can. Design the exercise so it fails visibly. Sets up Session 7. |
| 7 | **Replace direct writes with a simple event queue: clients post events, a single worker processes them in order**; same but implement a basic publish-subscribe pattern instead; *discuss how this pattern scales and where it breaks — what happens if the queue fills up?* | event-driven architecture, queues, why serialising writes solves the concurrency problem, the tradeoff between simplicity and throughput | This is the seed of async thinking and message brokers without naming them yet. Keep it small — an in-process queue is enough to demonstrate the idea. Note that this leads toward the CI/CD and larger architecture booklets. |
| 8 | **Replace the custom socket protocol with HTTP: rewrite the server to speak HTTP manually (raw sockets, but valid HTTP responses), then switch to a library**; curl against it to verify; *decode an HTTP request by hand and explain each line* | HTTP as a protocol, request/response structure, headers, status codes, what a web server actually does | The contrast with Session 5's invented protocol is the lesson — HTTP is a solved version of the same problem. Make that explicit. |
| 9 | **Build a web API for the collection using Flask or FastAPI: routes for list, get, add, delete**; same but design the API RESTfully and discuss what REST actually means; *add pagination and discuss why it matters* | web APIs, REST as a convention, JSON over HTTP, routes and handlers, the difference between a web API and a web page | The student now has two ways to access their data: CLI and API. Session 10 makes this explicit. |
| 10 | **Refactor the CLI and the web API to share the same data layer and business logic — the interface is different, the core is the same**; same but add a third interface (e.g. a simple batch import script) that also uses the shared core; *draw the architecture as it now stands and identify where each concern lives* | separation of concerns, interface vs core, why the same logic shouldn't be written twice, architecture without calling it architecture | This is the conceptual payoff of building the same thing two ways. The student should feel that "add a new interface" is now easy because the core is cleanly separated. |
| 11 | **Add HTML responses to the web API: return a formatted page instead of JSON for at least one route; discuss why the browser needs more than JSON**; same but build the HTML by string concatenation first, then switch to a template; *inspect the HTTP response in the browser's dev tools and explain each part* | HTML basics, why formatting exists, templates vs concatenation, the browser as a document renderer not just an HTTP client | Keep HTML minimal — semantic structure, not design. The point is "the browser renders documents, not data." |
| 12 | **Build a static website for the collection: a home page, a list page, a detail page, served as files**; same but generate the static files from the database at build time (static site generation); *discuss when static is enough and when you need dynamic* | static sites, file serving, the distinction between build time and request time, when static is the right choice | A deliberately simple version of a website — no JavaScript, no forms. Sets up Session 13's contrast. |
| 13 | **Make the website dynamic: a form to add a recipe, server-side rendering, a page that reflects live database state**; same but add a simple search form; *add a small piece of client-side JavaScript and explain what the browser runtime is doing that the server cannot* | dynamic websites, server-side rendering, forms and POST requests, the browser as a runtime not just a viewer, the client-server boundary | The JavaScript note is a concept session not a JS tutorial — "here is why the browser is different from the server" is the point, not "here is how to write JS." |
| 14 (final) | **Deploy the application to a real server: install dependencies, configure environment variables, run the web server as a persistent process, verify the CLI and web app both work against the deployed database**; same but automate the deployment with a simple shell script; *add a basic health check endpoint and explain what monitoring means* | deployment, environment configuration, process management, the difference between dev and production, what "running in production" actually means | True capstone — the student now has something at a real URL that they built entirely themselves from a CLI tool upward. Worth an explicit "look at the stack you're standing on" callback to Session 1. The health check extension seeds Booklet 3. |

---

### Key design decisions

**One continuous project.** Every session builds on the previous one's
output. The student should never throw away what they built — they should
extend, refactor, or migrate it. This is what makes the arc feel like real
development rather than a series of exercises.

**The domain is the student's choice, made in Session 1 and fixed.** The
coach should help the student pick something genuinely interesting to them
— investment in the material is higher when it's *their* recipe collection
or *their* music library. The booklet's worked examples use recipes; the
student substitutes their own domain.

**The pain is deliberate.** Sessions 1–2 (custom format) and Session 5
(raw sockets) are intentionally awkward. The student should feel the
friction before the solution appears. Don't smooth it over in the writing.

**Concepts emerge from problems, not the other way around.** The session
flow should always make the problem visible before introducing the concept
that solves it. "Here's what breaks" before "here's why databases exist."

**The CLI and web app must coexist.** Session 10 is the architectural
moment where the student sees their two interfaces sharing one core. This
should feel like a revelation, not a refactor. Set it up carefully in
Sessions 8 and 9 by keeping the data layer cleanly separated even before
the student knows why.

**Deployment is the capstone, not an afterthought.** Session 14 should
feel as significant as Booklet 1's testing session — the moment that
closes the arc. "You built this, and now it's running on a real server"
is the emotional payoff.

---

### What is deliberately excluded (saved for Booklet 3: *We're All Mad Here*)

- Input validation and sanitisation
- Authentication and authorisation
- Data migration versioning and rollback
- Logging and observability
- Error handling at scale
- Rate limiting and security hardening

These are the "what happens when the real world hits your application"
topics. Booklet 2 builds something that works; Booklet 3 makes it
production-worthy.

---

### Style notes (same as Booklet 1)

- Tone: warm, direct, not condescending.
- Prose: flowing sentences, not bullet points. Code blocks for all code.
- Length: Ladybird-style brevity. Each session completable in 30–45 minutes.
- Voice: a coach who has run these sessions live, not a textbook by committee.
- The four-beat structure stays visible and labelled throughout.

---

## Repository structure (both booklets)

```
through-the-coding-glass/
  README.md                    # series overview, how to navigate
  booklet-01-foundations/      # Through the Coding Glass
    PROJECT_BRIEF.md
    _quarto.yml
    index.qmd
    sessions/
      ...
  booklet-02-curiouser/        # Curiouser and Curiouser
    PROJECT_BRIEF.md
    _quarto.yml
    index.qmd
    sessions/
      01-cli-custom-format.qmd
      02-serialisation.qmd
      03-indexing-search.qmd
      04-database.qmd
      05-sockets.qmd
      06-concurrency.qmd
      07-event-driven.qmd
      08-http.qmd
      09-web-api.qmd
      10-cli-and-web-together.qmd
      11-html-formatting.qmd
      12-static-website.qmd
      13-dynamic-website.qmd
      14-deployment.qmd
  booklet-03-mad/              # We're All Mad Here (placeholder)
    PROJECT_BRIEF.md           # title and concept only — content TBD
  .gitignore
```
