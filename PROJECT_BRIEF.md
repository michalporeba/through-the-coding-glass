# Through the Coding Glass — Project Brief

## What this is

A technical education project: a short booklet (the first in a planned series)
teaching computer science and software engineering concepts through small,
self-contained coding exercises. It is concept-first rather than
language-first — CS and SWE ideas drive the spine, with Python as the
vehicle ("just enough Python to do it").

The title is **Through the Coding Glass**, referencing the Alice in
Wonderland sense of going through a looking glass into a deeper world —
each session opens a door the previous one didn't show existed.

The working tagline / positioning angle (use in the preface, not
necessarily the cover): **"Beyond the Prompt"** — in a world where
generative AI can produce working code on demand, this booklet teaches
what AI cannot: the internal model needed to understand what that code is
actually doing, judge whether it is correct, and know what to ask for in
the first place.

---

## Audience

**Primary:** someone new to programming, or with limited experience, being
coached one-on-one or working through the material solo.

**Secondary:** coaches and mentors using this as a run-sheet — the
document is explicitly designed to teach both the material and how to
coach it. The four-beat session structure (see below) should stay visible
throughout so a coach using this document can replicate the method with
their own students.

---

## Format

A **Quarto book** — `.qmd` files, rendered to:
- Static website (primary, published to GitHub Pages)
- PDF (for download)
- EPUB (for e-readers)

This is **Booklet 1** of a planned series. Future booklets will cover:
- Algorithms and data structures (expanded)
- Full-stack: from data storage to web applications
- CI/CD (e.g. Drone CI)
- Data analysis (pandas/polars)
- Streamlit / building something visible

Each booklet will be a separate Quarto book project. The repository
structure should accommodate multiple booklets without restructuring.

---

## Session format (the four-beat structure)

Every session follows the same shape. This must be visible and explicit
in the text — it teaches coaches how to run the material, not just
students how to learn it:

1. **Review** — look at the previous task's solution(s) together
2. **Alternatives** — discuss other ways it could have been solved, and
   whether any are better (clearer, faster, more idiomatic, more robust)
3. **What this opens up** — the previous solution exposes a limitation,
   edge case, or natural next question; this is the hook for the new concept
4. **New task** — set the next exercise, tied to the new concept

---

## Content: the session table

Two optional sessions (basics groundwork) + 14 core sessions = 16 total.

Overall time commitment: under 10 hours. Suitable for:
- Hour-a-day self-learners (two weeks)
- Once or twice a week coached sessions (6–12 weeks)
- Intensive: a session or two per day

### Task notation
- **Bold** = primary task
- Normal = alternative task (different path to same concept; for variety
  across cohorts or re-practice)
- *Italic* = extension (stretch/depth addition, not a substitute)

---

| # | Problems | Key concepts | Notes |
|---|---|---|---|
| 1 (optional) | **CLI greeting with parameter, conditional, loop**; number-guessing game; small CLI form with validation; *extended FizzBuzz* | variables, output, conditionals, loops, CLI args, git basics | Skip if student already fluent in loops/conditionals. No functions or classes yet. Git introduced as rollback safety net. |
| 2 (optional) | **Refactor Session 1 into functions**; temperature converter with separate functions per direction; *function calling function* | functions, parameters, return values, scope | Skip if student comfortable with functions. Framed as organising existing code, not new syntax for its own sake. |
| 3 | **Manual binary + hex conversion (no built-ins), ROT13 via ord/chr**; Caesar cipher generalised + decoder; ASCII explorer (char → bin/dec/hex/printable?); *reverse/upcase a string with accents or emoji and explain what breaks* | number bases, encoding, ASCII, ord/chr, intro to Unicode problem | Typical start for experienced students. Italic extension is a teaser for Unicode pain — not meant to be fully solved here. |
| 4 | **Word/character frequency counter reading a real text file, writing results to output file**; palindrome/anagram checker against a wordlist file; tokeniser with stats (longest word, average length, most common); *strip punctuation, save frequency table — it will be reused in Session 15* | file open/read/write, text as data vs text as code, parsing, tokenisation, frequency counting | Bridges naturally from Session 3 ("we know what a character is — now count them in something real"). Extension explicitly seeds Session 15 (Huffman). |
| 5 | **Run-length encoding: encode and decode**; RLE on a 2D grid / bitmap-like input; *compare compression ratio across input types (text, repetitive, random) and explain when RLE makes things bigger* | compression basics, encode/decode symmetry, when algorithm assumptions fail | Sets up Session 6's "bigger not smaller" contrast. |
| 6 | **Base64 encode and decode at bit level**; Base64 a small binary file and verify round-trip; *measure ~33% size overhead and discuss why the trade is still worth it (email, URLs, JSON payloads)* | bit grouping/regrouping, size vs compatibility tradeoff | Pair explicitly with Session 5 as "shrink vs grow" — name this contrast in the text. |
| 7 | **Bank account class: balance, deposit, withdraw (withdraw must refuse to go negative)**; simple inventory/character class (items, health, use_item); *add a transaction history attribute and a method to print it* | classes, encapsulation, state + behaviour together, why not just a dict | "Memory objects" session. Callback: "remember the calculator's malformed-input problem? Encapsulation is one way to prevent bad state happening at all." |
| 8 | **RPN calculator using a plain array as stack, one function per operation**; same but operations passed as a list rather than typed interactively; *handle malformed input (mismatched operators/operands) gracefully* | stacks conceptually (not yet abstracted), parsing, evaluation | Deliberately inelegant — this version exists to set up Sessions 9 and 10. Tell the student this explicitly. |
| 9 | **Refactor calculator: dispatch operations dynamically via dict of op→function so adding an operator needs no new if/elif**; same refactor but operations loaded from a config/spec; *add a new operator (modulo, power) and notice how little changes* | dynamic dispatch, open/closed thinking, why structure matters as code grows | First explicitly "engineering" session — name that shift to the student. |
| 10 | **Build a custom Stack class (push/pop/peek/is_empty) and plug it into the calculator**; Stack with fixed max size and overflow handling; *implement the stack on a linked list and discuss why you might* | encapsulation, what a stack actually guarantees, data structure as part of the design | Linked list extension deliberately previews Session 12. |
| 11 | **Add error handling to the calculator (try/except on bad input, useful error messages)**; error handling in the file reader from Session 4 (missing file, empty file); *distinguish expected errors from unexpected ones in how you handle them* | exceptions, try/except, fail gracefully vs fail loudly | Reuses two earlier programs — no new domain to learn, which lets the engineering concept breathe. |
| 12 | **Memoized Fibonacci: write naive recursive version first, observe it slow down, add dict cache**; recursive "count change combinations" memoized; *visualise the cache filling by printing memo state at each call, then count how many calls are saved* | recursion, memoization, dict as cache, why structure changes behaviour not just style | Natural lead-in to complexity intuition — "watch it slow, then watch the fix" does the Big-O lesson without a separate session. Place immediately before Session 13. |
| 13a | **Josephus problem as a circular linked list elimination game: choose N, watch each elimination, find the survivor**; same with player-choice mode ("where should you stand to survive?"); *generalise to variable step size and compare survivor positions* | circular linked lists, node removal mid-list, why not an array | The reverse-direction / removal trick is the payoff — cheap in a linked list, awkward in an array. Make that comparison explicit. |
| 13b | **Directory tree walk: recursive traversal printing structure and file sizes, composite pattern**; same with configurable depth limit or file-type filter; *read file contents and compute word counts across the whole tree* | trees, recursion applied to real OS interaction, composite pattern, real-world I/O | Recursion already familiar from Session 12 — this is application, not introduction. Good place to show "the same idea, now doing real work." |
| 13c | **Town map graph: places and roads as adjacency list, find if two towns are connected, count hops between them (BFS)**; friend network / degrees-of-separation framing; *find all towns reachable within N hops* | graphs, adjacency representation, BFS as "spreading out from a point" | Hands the exact data and structure forward to Session 14 — the map built here is the one used there. Say so explicitly. |
| 14 | **Shortest path on the town map from Session 13c (Dijkstra, simplified)**; BFS-only shortest path on unweighted graph (legitimate easier alternative for less experienced cohorts); *compare the two approaches and explain when BFS alone is not enough* | weighted graphs, greedy choice, complexity intuition | The unweighted/BFS version is a genuine alternative, not just practice. |
| 15 | **Huffman encoding: build frequency tree, encode a string, decode it back** | trees, greedy algorithms, priority queues (lightly), full-circle callback to Sessions 3–6 | No real alternative. Extensions only: *compare output size against Base64 and RLE on the same input; use the frequency table saved in Session 4 if the student did that extension.* Natural closing concept — worth an explicit "look how far you've come" callback to Session 3. |
| 16 (final) | **Write a test suite covering 2–3 earlier programs of the student's choice; seeded-bug variant: a bug is planted in an earlier program, student writes a failing test that pinpoints it, then fixes it**; open choice of which programs to test; *add edge-case tests the student missed first time round (empty input, single-element stack, zero-frequency Huffman input)* | testing as specification, regression protection, red-green-fix workflow, edge cases | True capstone. Explicitly asks the student to revisit earlier work with a critical eye — closes the loop on the "alternatives discussion" habit from every session's Beat 2, now made formal and code-backed. Closing line: "every session you discussed whether a solution was good — now you can prove it." |

---

## Key design decisions (do not change without reason)

**Alternatives vs extensions are distinct.** True alternatives are different
paths to the same concept — useful for varying across cohorts or for
re-practice. Extensions are stretch/depth additions to the core task, not
substitutes. This distinction must be maintained in formatting and in how
they are introduced in the text.

**The four-beat structure is content, not scaffolding.** Keep it visible
and labelled in every session. It teaches coaches how to run the material.

**"No shortcuts" must be justified each time.** When a task says "don't use
the built-in" (e.g. no `bin()`, no standard stack library), the text must
say why in one sentence. The rule is pedagogically motivated, not dogmatic.

**Engineering practices are included because they help do CS better** — not
as separate concerns. Error handling (Session 11) and testing (Session 16)
are placed where they become necessary, not front-loaded as rules.

**The narrative arc matters.** Sessions 4→15 (frequency table reused in
Huffman), 8→9→10 (calculator evolves across three sessions), 12→13b
(recursion taught then immediately applied to real OS interaction), and
13c→14 (same graph handed forward to shortest path) are deliberate
callbacks. Preserve them.

---

## What to build (instructions for Claude Code)

### Phase 1: Scaffold the Quarto project

1. Create a repository structure that accommodates a series of booklets:
```
through-the-coding-glass/
  booklet-01-foundations/
    _quarto.yml
    index.qmd          # preface / how to use this book
    sessions/
      01-basics.qmd
      02-functions.qmd
      03-encoding.qmd
      04-text-and-files.qmd
      05-run-length-encoding.qmd
      06-base64.qmd
      07-classes.qmd
      08-rpn-calculator.qmd
      09-refactoring.qmd
      10-custom-stack.qmd
      11-error-handling.qmd
      12-memoized-recursion.qmd
      13a-josephus.qmd
      13b-directory-tree.qmd
      13c-town-map.qmd
      14-shortest-path.qmd
      15-huffman.qmd
      16-testing.qmd
    _book/             # Quarto output (git-ignored)
  booklet-02-xxx/     # placeholder for future booklets
  README.md
  .gitignore
```

2. Configure `_quarto.yml` for:
   - Book format with HTML, PDF, and EPUB outputs
   - GitHub Pages deployment
   - Python code execution enabled
   - Clean, readable theme (suggest `cosmo` or `flatly` as starting point)

3. Create a GitHub Actions workflow for automatic build and deploy to
   GitHub Pages on push to main.

4. Each `.qmd` stub should contain:
   - YAML front matter (title, session number, optional flag if applicable)
   - The four section headings: Review, Alternatives, What This Opens Up,
     New Task
   - The session's row from the table above as a comment block so the
     content author knows what to write
   - A placeholder code block in Python

5. Write the `index.qmd` preface covering:
   - What this booklet is and is not
   - The "Beyond the Prompt" positioning (AI produces code; this teaches
     you to understand it)
   - The four-beat session structure explained
   - How to use the book (coach vs self-study, time commitment)
   - The series overview (this is booklet 1; here is where it leads)
   - The "no shortcuts" philosophy and why it applies

### Phase 2: Content (after scaffold is confirmed working)

Fill in sessions starting with Sessions 3 and 4 as fully worked examples
(Sessions 1 and 2 were partially drafted in an earlier document — ask the
author for that draft). Then work session by session, maintaining:

- The four-beat structure in every session
- A short "coach's note" callout per session explaining any non-obvious
  facilitation choices
- A "why no shortcut here" note wherever a built-in is deliberately avoided
- Cross-session callbacks named explicitly (e.g. "you'll use this frequency
  table again in Session 15")
- Python code examples that are minimal, runnable, and correct

---

## Style notes

- Tone: warm, direct, not condescending. Assumes the reader is intelligent
  but new to this specific idea.
- Prose: no excessive bullet points. Explanation in flowing sentences.
  Code blocks for all code, however short.
- Length: Ladybird-style brevity. Each session should be completable in
  30–45 minutes. The writing should reflect that — enough to understand and
  do the task, not a comprehensive reference.
- Voice: the author has run these sessions live, one-on-one. The text
  should feel like a coach who has done this before, not a textbook written
  by committee.
