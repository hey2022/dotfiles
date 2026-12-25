---
name: anki
description: Create, edit, and design Anki notes using the user's application-first retrieval principles, AnKing clozes, specialized models, course and subject tags, deck routing, and inbox workflow. Use when making cards, converting learning into spaced repetition, or designing note types.
---

# Anki

## Core principle: practice knowledge as it will be used

Match the cue to the situation, the information available, and what the
user must recall or do. Recognizing a method, executing it, recalling a
proof idea, and writing a proof are different retrieval tasks.

A card tests one meaningful task, not necessarily one fact or step. Keep
a procedure, proof, derivation, or reasoning flow together when the user
will perform it as a unit. Add component cards only when they train
something independently useful or target a specific weak point.

Whole-process and component cards can coexist when they train distinct,
independently useful retrieval tasks; neither automatically replaces
the other.

Schedule reusable knowledge worth retrieving. Leave routine exercises and
calculations to ordinary practice unless the task itself is worth recalling.

### Keep tested answers lean

The default is a short, assessable answer—often one sentence or a few
key moves—not an essay. Length is justified only when the user is
actually performing the whole unit as one retrieval task.

- For procedures, omit redundant micro-steps while preserving all
  essential moves needed to reconstruct the intended process, whether
  mentally or in writing. Keep complete details when accurate written
  or typed construction is the retrieval task.
- Put illustrative examples in Extra. Keep an example in the tested answer
  when producing one is the task, such as giving a counterexample.
- If an answer is a list of independent facts, split it only when each
  component is independently useful.
- Do not exclude a proposed card merely because it is a general fact.
  General principles and definitions are valid retrieval targets. Exclude
  only trivial, duplicated, or low-value proposed cards.
- If a card is vague, add the missing context to the cue rather than
  padding the answer.

### Prefer concise, natural cues

Use the shortest natural cue that makes the retrieval task clear without
giving away the answer. A term alone usually cues a definition. A theorem
name, formula, diagram, or problem pattern can also suffice when the
expected response is clear from convention.

Add wording when it changes what's being asked: when to use a method versus
how to execute it, or stating a theorem versus writing its proof. Include
necessary conditions. Accept equivalent answers unless exact wording is
the task.

Cue the whole task when the user needs to perform it as a unit. For example,
“How do you prove that (f:A\\to B) is surjective?” cues the full proof
flow; “You’ve solved (f(x)=y)” cues only what comes after finding a
candidate input.

## Note types: inspect the live collection

Use Anki MCP as the source of truth for models, fields, templates, tags,
and existing notes. Inspect relevant models and a few examples as needed;
reuse information already inspected during the session.

Do not maintain a fixed schema inventory or fetch every model. If MCP is
unavailable, ask for the necessary details or provide a labeled draft
rather than guessing fields.

Some add tools reject a note unless every field key is present. Pass unused
fields as empty strings; this is a request-shape requirement, not a content
rule.

### AnKing: default general-recall format

Prefer `AnKing` over generic Cloze or Basic for general recall, unless a
specialized model better fits the intended task.

Use concise cue → clozed answer formats.

Use the bidirectional format below by default for terminology. When only
forward recall is useful, use:

```html
[Term]<br>
{{c1::[Definition]}}
```

An explicit question is useful when it clarifies the task:

```html
How do you perform [task] under [conditions]?<br>
{{c1::[complete answer or procedure]}}
```

One cloze can hide a complete answer or process. Use the same number for
material recalled together and different numbers for separate cards.

Put supporting explanation in Extra. Keep material that must be actively
recalled in the tested content.

#### Formula cards

Show the equation structure when it helps specify what's being recalled.
For a one-way formula, usually show the left side and cloze the right:

```html
Polar area element: \(dA={{c1::r\,dr\,d\theta}}\)
```

For a named formula, a cue line followed by the whole formula as one cloze
may read more naturally:

```html
Polar area element<br>
{{c1::\(dA=r\,dr\,d\theta\)}}
```

Define unfamiliar symbols on the front if the user needs them to answer,
unless their meaning is itself being tested. Use Extra for notation notes
that are helpful but not needed to answer.

### Bidirectional recall

For terminology cards, default to term → definition and definition → term
when the definition clearly identifies the term without giving it away.
Keep the card forward-only if the definition fits multiple distinct
concepts or naming the term is not useful. Accept equivalent names and
common abbreviations. In `AnKing`, use one note with separate clozes:

```html
{{c2::[Term]}}<br>
{{c1::[Definition]}}
```

- `c1`: Term → Definition.
- `c2`: Definition → Term.

When adding a reverse card to an existing note, preserve the wording unless
a wording change is separately proposed for review. Prefer one direction
for named laws or theorems, situations → methods, and tasks → procedures,
proofs, or implementations. For example, recalling Gauss's law from its
name does not imply the name is worth recalling from the formula.

### One-by-one processes

For progressive recall of one process, use separate clozes with the same
number and set the `One by one` field to `1`:

```html
[Task or procedure cue]<br>
1. {{c1::First step.}}<br>
2. {{c1::Second step.}}<br>
3. {{c1::Third step.}}
```

This is one scheduled card with individually revealable steps.
Verify the live field name and behavior before writing.

Use one-by-one only for a genuine multi-step procedure, and only for the
key moves—usually 3–4 steps, not every algebraic micro-step. Do not add
a step for an action already implied by a later step, such as “compute the
Jacobian” immediately before “multiply by the Jacobian.”

Progressive revelation and recalling the whole answer before feedback
are different valid tasks. Use a single whole-answer cloze when that
better matches the intended practice.

### Cloze and MathJax safety

Both of these work:

- MathJax inside the cloze: `{{c1::\(a+b\)}}`
- MathJax outside the cloze: `\(a+b={{c1::c}}\)`

One-by-one notes are the exception: their reveal script breaks on a cloze
inside MathJax. In notes with `One by one` set, keep every cloze outside
MathJax and give the hidden part its own MathJax, with the visible cue in a
separate MathJax span:

- One-by-one safe: `\(x=\) {{c1::\(r\cos\theta\)}}`
- One-by-one unsafe: `\(x={{c1::r\cos\theta}}\)`

Within clozed MathJax, adjacent TeX closing braces can be read as the
cloze terminator. Insert harmless whitespace between those braces:

- Safe: `{{c1::\(\sqrt{\mathbf{v} }\)}}`
- Unsafe: `{{c1::\(\sqrt{\mathbf{v}}\)}}`

Use Anki MathJax `\(...\)` and `\[...\]`, and HTML for field formatting.
Where HTML parsing could interfere with mathematical comparison symbols,
prefer `\lt` and `\gt` inside MathJax.

### Specialized models

Use suitable existing models for statements, definitions, proofs,
strategies, and structured objects. Relevant examples include
`Mathmatical Statement` (exact spelling), `Problem Strategy`, `VSEPR`,
and `Geometric Shapes`.

Prefer `Mathmatical Statement` for named definitions and theorems when
their natural-language and formal/symbolic versions support distinct,
useful retrieval tasks (such as stating, identifying, or translating).
Use AnKing for simpler term–meaning recall, lists, procedures, or when
the specialized model would generate unnecessary retrieval directions.

Choose based on the intended retrieval tasks and the cards the actual
templates generate, not merely the shape of the knowledge or which
models neighboring notes use. Do not create reverse cards solely
because a model supports them.

For definition notes in `Mathmatical Statement`, write a concise prose
characterization in `Statement` that identifies the concept without naming
it, e.g. "a graph homomorphism that is left-cancellative." The Identify
card uses `Statement` as its cue and falls back to `Formal` if `Statement`
is blank. Set `Name` to `Definition of X` for the State prompt. Make sure
the State answer includes any condition the user is meant to recall.

Add a symbolic version in `Formal` only when translating between the two
versions in both directions is worth practicing. Leaving `Formal` blank
skips the Translate and Meaning cards.

`Formal` must be a faithful symbolic translation of `Statement`: each
side should state the same condition. Avoid notation-only formalizations
that just name the concept with a symbol, such as
`\(\operatorname{dom}(f)=X\)` and
`\(\forall x\exists y\,(y=\bigcup x)\)`, and avoid formalizing an
equivalent characterization rather than the stated one. When a course
gives both a primitive (e.g. ∈-only) form and a shorthand, use the
primitive form in `Formal` and put the shorthand in Extra. If no
faithful, non-trivial symbolic version exists, leave `Formal` blank.

The user welcomes new models for recurring objects with multiple useful
retrieval directions, such as diagram → name or equation → graph.

Choose meaningful directions rather than every possible permutation.
Inspect which cards populated fields generate. Distinguish proof ideas
from complete proofs; do not invent theorem names just to fill fields.

When designing a model, specify its fields, cue → response relationships,
and conditional card generation. Create or change models when requested;
remember that template changes affect other notes using the model.

## Tags: context and subject are independent

Organize primarily through existing tags.

- Course/source context: `UIUC::CS::173`, `tsinglan::linear-algebra`.
- Subject: `math::set-theory`, `math::graph-theory`,
  `math::linear-algebra`.

Use both dimensions when applicable. Inspect and preserve existing spelling
and hierarchy. Do not apply a course tag to unrelated material or invent
a replacement taxonomy.

Reuse equivalent knowledge across courses and add context tags rather
than duplicating notes solely for another class. Distinct useful retrieval
tasks are not necessarily duplicates.

## Home decks: activity and priority

- `Main::Primary`: default for current, normal-priority recall.
- `Main::Secondary`: lower-priority material; lower desired retention.
- `Main::Construction`: tasks requiring writing or typing, such as written
  proofs and implementations; scheduling is tuned for that activity.

Most cards, including complete procedures recalled mentally, belong in
`Main::Primary`.

Reserve `Main::Construction` for tasks explicitly requiring written or
typed responses, currently primarily complete proofs and code
implementations. Length or multiple steps alone do not imply Construction.

Route by the actual task. Decks are card-level: one note may generate
written-proof cards for Construction and statement-recall cards for Primary.

Ask when the intended activity is unclear or lower-priority Construction
material needs a routing decision. That combination is not yet established.

Filtered decks are study views, not destinations for new notes.
Do not change scheduling or rebuild filtered decks unless requested.

## Inbox: AI-complete is not user-reviewed

All AI-created notes receive `inbox`, including "ready-to-study" requests.
Create complete, checked content; inbox is not an excuse to leave errors.

- Workspace: `inbox` and not suspended.
- Deferred backlog: `inbox` and suspended.
- Accepted notes: `inbox` removed.

New cards remain unsuspended for the active creation workspace.
Remove `inbox` only when the user indicates acceptance or requests removal.
Suspend deferred material when requested, not automatically.

Saved workspace search:

```text
tag:inbox -is:suspended
```

The filtered workspace study deck additionally restricts cards to:

```text
(is:due OR is:new)
```

A filtered deck is a snapshot: removing `inbox` or changing suspension does
not update a built deck until it is rebuilt. Rebuild only when requested.

Editing a deferred note can create new sibling cards—for example, adding a
new cloze number. Suspend those siblings too and re-check that the backlog
is still fully suspended.

The user also captures incomplete lecture placeholders. Preserve these
when requested without inventing missing content or treating them as finished.
When a placeholder admits more than one reading, infer from the course,
tags, neighbouring notes, and recent work. If the readings remain plausible,
ask or leave the note suspended rather than choosing one.

Tags affect whole notes. Before removing `inbox` from a multi-card note,
check that all intended cards are ready.

## Selection, formatting, and workflow

When converting learning into cards, prioritize reusable concepts,
conditions, methods, whole processes, and demonstrated misconceptions.

Select worthwhile retrieval tasks at multiple levels, including:

- Essential definitions, theorem statements, and necessary conditions.
- Conceptual relationships, comparisons, and distinctions.
- Important examples and non-examples that clarify a concept.
- Recognizing applicable methods and diagnosing common misconceptions.
- Complete procedures, proofs, and implementations when recalling or
  constructing them is itself a meaningful performance task.

If two cards test the same thing, keep one and move useful detail into
Extra. Merge special cases into one general card only when each follows
trivially from the general rule (like `n % 2 == 0` instead of listing
`n == 0`, `n == 2`, …). Keep a special case as its own card when deriving
it takes real work, so remembering the result saves time. Don't turn every
exchange into a card or aim for a fixed count.

**Decision cards.** When a few methods or results are easily confused
because they fit similar-looking problems (Green's vs. Stokes vs.
divergence theorem, which convergence test), make one one-by-one AnKing
card listing each situation as a visible cue with its method in a cloze.
Keeping them together trains telling them apart, which separate cards
can't. Keep each line's answer short; the full procedures live on their
own cards. If one line keeps failing, add a component card for it.
Methods that nothing is confused with, or tasks that name their own
method ("prove f is injective"), don't need a decision card.

Whenever this skill is used to create or revise cards, show drafts using the
draft review by shape below and get approval before writing to Anki. This
applies to standalone requests, single cards, batches, and follow-ups.
Requests like “create a card” or “add those definitions” still enter draft
review. Proceed directly if the user explicitly asks to skip drafts or
approves an exact draft already shown.

Before drafting, establish the intended retrieval tasks, inspect relevant
models and templates, search for overlapping notes, and select appropriate
home decks and existing context/subject tags.

Read complete fields before editing; never write truncated excerpts back
into notes.

Before drafting course cards, check the workspace for the course's own
materials—lecture notes, readings, problem sets. When they exist, follow
their definitions, notation, and terminology even if a standard textbook
differs, and record the source in Extra. Without such a source, use
standard knowledge without claiming that its wording or notation matches
the course exactly. Preserve course context tags when the user has
established that context.

### Draft review by shape

Group the planned notes by shape: note type plus card structure (e.g.
single-fact cloze, definition cloze, list, multi-row table, one-by-one,
two-way cloze, Historical ID, edit to an existing note, suspend/unsuspend).
Notes of the same shape share formatting decisions, so feedback on one
draft usually applies to the rest of its shape, and sometimes beyond it.

**Sets.** Show 3–5 drafts at once. Fill the slots in this order:

1. **Revision:** revisions of drafts the user commented on, but only for judgment
   comments (vague, stylistic, interpretive) or when the change was
   material. For mechanical comments, confirm the change in one line
   instead (e.g. "Dates moved to Extra on 7 notes") and use no slot.
1. **Propagation check:** for each change that has just settled, one affected
   note (see Propagating feedback). Finishing the check on a change comes
   before opening new shapes, so feedback is verified while it's fresh.
   Only one per change, so a far-reaching change can't crowd out new
   shapes; further affected notes compete as risk samples.
1. **New shape:** one representative from each shape not yet approved, picking its most
   typical member.
1. **Risk sample:** remaining slots go to the unseen notes most likely to draw a comment,
   from any shape: affected notes not yet shown, unverified answers,
   unusual length or structure, judgment calls (planned changes to notes
   already in the user's collection, interpretive claims), and notes least
   like the approved examples. A note that differs from an approved
   example only in its fact, with none of these risks, is already covered
   by that approval; don't spend a slot on it.

**Propagating feedback.** An "affected note" is any other note the change
touched. Usually that is the same shape, but some comments cut across
shapes (e.g. "no dates in clozes" touches single-fact, list, and table
notes alike); apply them wherever they fit, while topic-specific feedback
stays with its topic. Mistakes happen more often when applying a change to
other notes than in the revised draft itself, so show affected notes once
the change is settled:

- **Mechanical comment:** apply it everywhere it fits right away and confirm
  in one line in the message (no slot). It is settled immediately; take a
  propagation-check slot in the next set only if applying it required a judgment call
  on some note (e.g. a date that is context rather than the answer), and
  show that note. If it applied uniformly, the one-line confirmation is
  enough.
- **Judgment comment:** re-show only the revised draft (as a revision) and hold the
  change for other notes. It settles when the user approves the revision;
  then apply it wherever it fits and show one affected note as a propagation check in
  the next set.

A comment on an affected note is handled like any other comment. If it
refines the earlier change rather than adding a new one, re-apply the
refined version to every note the earlier change touched, including the
draft where it started (A → A' then B → B'' means A becomes A'' too), then
check one of them as a propagation check. Chains narrow toward edge cases and end quickly.

**Label** each draft `[i/n] · <note type> · <shape> (k like this)`: `i/n`
counts notes shown out of the batch total (a note with sibling cards counts
once), and `k` is how many notes in the batch share the shape, i.e. how far
feedback on it reaches. If the plan changes, update `n` and briefly say why.
On the next line, state which slot rule selected the draft and why, e.g.
`Propagation check · no-dates fix`, `Risk sample · unverified answer`,
`Risk sample · changes one of your existing notes`, `New shape · first list card`. A
single newline doesn't render as a break in Markdown, so separate the two
lines with a blank line or a trailing backslash.

**Rendering.** Show the exact wording of each proposed card. For AnKing,
show the exact cloze text once, preserving wording, line breaks, and cloze
numbers. Render drafts so they read like the card: Markdown with math in
`$…$`, each cloze marked visibly (e.g. bold with its number, **[c1: …]**),
and plain lists for steps. Never show drafts as raw HTML/LaTeX in code
blocks; show raw field HTML only when asked. If a note generates multiple
cards, list what each cloze tests (e.g. `c1`: term → definition; `c2`:
definition → term). For other models, show only the cards the populated
fields and live templates will generate. Show the full proposed Extra for
each draft that has it, rendered as it will read on the card.
Separate drafts in a review set with a Markdown horizontal rule (`---`)
on its own line, with a blank line above and below.

**Accept-all summary.** End every set with one line stating what "accept
all" would leave unreviewed: counts for format risk (structure, length, or
layout unlike any approved draft) and content risk (answers not confirmed
by course material or another source), each followed by a short label for
the kind of notes, e.g. "4 format risk (multi-part theorems)".
Don't list or describe individual notes; the next set shows them.

**Responses:**

- **Numbered feedback:** Treat the other drafts shown in the current set as
  approved unless the user gives broader feedback or says otherwise. Carry
  the commented drafts forward for revision using the slot rules above.
  Apply broader feedback to all affected drafts and show material revisions
  through the same rules.
- **Next:** Approve the drafts shown in the current set and continue to the
  next set. If review is complete, apply the approved changes.
- **Accept all:** Finish the current review and write all remaining in-scope
  notes or edits using the feedback so far, including unseen drafts.

Approval of a representative draft settles its shape's format. Unseen
members of that shape appear only as risk samples. A material change to an
approved cue, tested answer, or set of sibling cards voids that approval.

Use one draft at a time only when 5 or fewer notes remain or when re-showing
a single revision.

**Writing.** Do not write to Anki during review. Batch-create new notes with
`inbox`, even if approved in chat. When reviewing existing notes, use the
current notes as drafts and show revisions in chat; apply the approved
changes in place at the end and verify the resulting cards. Leave other
notes and existing inbox status unchanged unless the user asks otherwise.

Save feedback for future sessions only when the user asks.

### Supporting examples

Use Extra for a concise example or a plain-language explanation of an
unfamiliar prerequisite when it helps the user understand the tested answer,
recognize when it applies, or recover the idea after a long gap. Choose
examples that directly illustrate the retrieval target. Leave Extra blank
when the answer stands on its own and there is nothing useful to add.

Do not create an additional scheduled card merely to include an example.

For code-related knowledge, include exact relevant syntax or a concrete code
snippet when executable code is part of what must be recalled.

Preserve complete implementations when reconstruction is the intended task.
Do not replace executable syntax with pseudocode when the actual code is
the retrieval target.

### Visuals and media

Proactively consider visuals when spatial, geometric, structural, or
directional relationships are central to the retrieval task.

Use visuals only when they materially improve understanding or retrieval,
not merely for decoration.

Choose the representation appropriate to the task:

- An existing, accurate lecture figure when it already illustrates the idea.
- Typst with CeTZ for original diagrams and schematics. Use CeTZ-Plot for
  simple function graphs and Python with Matplotlib for plots based on data,
  simulations, or numerical computations.
- An image-generation tool for illustrations where visual realism is useful
  and exact mathematical geometry is not required.

Prefer precise diagrams over generated illustrations when
correctness depends on geometry, orientation, labels, or scale.

Export original figures as SVG or PNG for Anki media. For Typst, use
`typst compile figure.typ figure.svg` to export an SVG.

Inspect all created or retrieved images before using them.

Verify mathematical and semantic correctness, including:

- Labels, units, axes, and coordinate conventions.
- Orientation, direction, vector order, and arrowheads.
- Scale and geometric relationships when they matter.
- Legibility at typical Anki review sizes.
- Sufficient contrast without relying solely on color.

Place visuals according to the retrieval task:

- Front: when interpreting the image is what the user must perform.
- Back or Extra: when the image explains or illustrates the answer.

Question-side images, captions, and alternative text must not reveal the
intended answer. Use separate unannotated and annotated versions when useful.

Use Anki MCP to store images, insert them into note fields, and verify
the resulting cards. Inspect images visually when possible; do not
claim visual verification based solely on HTML or metadata.

Preserve useful attribution when reusing third-party images.

### Card quality and revision

Before writing, check every intended front in isolation, with no answer,
neighboring cards, or source material. Confirm that it sets a clear task
without giving away the answer, and that the expected answer is correct and
assessable. Check assumptions and scope; don't present a special case as
the general rule. Mental recall should be workable without external tools;
substantial written or typed work is fine when that is the task.

When an existing card repeatedly fails, distinguish genuine difficulty
from poor card construction. Investigate ambiguity, insufficient context,
interference, excessive unrelated work, and answer leakage.

Revise poorly constructed cards when requested, but preserve genuinely
difficult, well-designed retrieval tasks.

When a card turns out to have a construction flaw, check for the same
flaw in notes of the same note type that were created around the same
time. Note IDs are creation timestamps, so nearby IDs usually mean the
same batch. Offer to fix them together.

Batch compatible writes and check for partial failures. After writing,
verify generated fronts and backs, including all siblings, for missing or
unintended cards, answer leakage, broken MathJax, and media references.
Check home decks, tags, and inbox state. Report what was actually created
or updated and flag any checks that couldn't be done.

When the user syncs across devices, offer AnkiWeb sync before and after
substantial card operations when appropriate. Local MCP operations do
not sync implicitly.
