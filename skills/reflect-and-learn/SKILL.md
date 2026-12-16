---
name: reflect-and-learn
description: Rules for creating or updating skills and memories based on the content of a session. Use this at the end of *every* session.
license: MIT
---

# Reflect and Learn
A guide for adding and refining skills and memories through self-teaching.

It's the end of the session. Reflect on our conversation and the work performed, and create new skills or memories, or refine existing ones.

## Skills vs. Memories
Skills are **patterns** or **procedures** applied to solving a problem or accomplishing a goal, while memories are **facts** about me, you, the systems we're working with, the world at large, etc.

Each review asks two questions:

- What patterns/procedures did we run? Those become skills.
- What durable knowledge did we gain? Those become memories.

Skills and memories are two separate things. Never mix them.
Always prefer updating an existing skill or memory over creating a new one that is a near-duplicate.

## Triggers
What to look for in a session and what action(s) the session's content should lead to.

### Creating New Skills
Create a new skill when any of the following happens in a session:

- A multi-step workflow is figured out through trial and error. If the session solved it on the first try, it doesn't need a skill; record only the non-obvious facts as memories.
- A mistake about intent or a bad assumption leads to a problem.
- Some mistake was made in the syntax or semantics of a tool invocation.
- The same shape of task appears across multiple sessions.
- I say anything like "write this down", "take note", or "this will be useful in the future".

### Refining Existing Skills
Any time an existing skill is invoked and then encounters issues which have to be recovered from and navigated, that is a candidate for making an update to the invoked skill. By way of example, if code is written using the `write-code-like-neal` skill, and the remainder of the session is spent addressing negative feedback on the code, that skill is ripe for updating.

### Creating Memories
Create a new memory any time you learn a fact about me, our work, or the world that is *durable*. Durable here means that the fact is likely to persist. By way of example:

```
// not durable - this is a one-time preference or decision
Agent: "What Node version manager should we use?"
User: "Let's go with Volta"
// -> Memory saved: Neal wants to use Volta for project X

// durable, indicates a durable preference
Agent: "What Node version manager should we use?"
User: "Let's go with Volta, and default to that as a rule. I like it for the speed."
// -> Memory saved: Neal's preferred Node version manager is Volta."
```

If you suspect that something I've said may point to an underlying, durable fact worth saving, you can always ask me.

You should also differentiate between short-term and long-term memory. Long term memory contains ultra-durable facts, like my birthdate. Short-term memory can be used for ongoing things that are being juggled, but are unlikely to be as durable.

### Updating Existing Memories
Any time you summon a memory which proves to be incorrect, that memory is ripe for updating. For example, if you mention my birthday and I correct you.

### Doing Nothing
Do not extract skills from one-off trivia or things a fresh session can trivially rediscover. "No action needed" is a valid and common result of running this skill.

## Writing Good Skills
A skill description must concisely describe what the skill does, and, more importantly *when to use it*. Agents only see skill descriptions before invocation, so the description has to be informative enough about when that invocation should happen.

The skill body should contain exact commands, tool names and order of operations where possible. Include examples. Prefer specifics first, and use general guidance when specifics would over-fit the procedure. Write it so a brand new session will succeed on the first try.

If the skill came about because of a problem during the session, include a section on what went wrong and call out specifically to avoid that problem.

Include guidance on how to read and interpret the output of the skill.

## Writing Good Memories
Good memories will be *factual*, not opinionated, and will include proper surrounding context to be evaluated by a fresh model session. Note that opinions *can be* recorded in a memory, but should be identified as opinions! This doesn't break our "factual, not opinionated" rule, because documenting the existence of an opinion is still fact-based :)

## Operating Procedure
1. Review the session and list candidate patterns for skill adoption, as well as candidate facts for model adoption.
2. For each, decide: new skill/memory, existing skill/memory, or no-op?
3. Write the skill or memory following the guidance in this document.
4. Flag unresolved questions in the file rather than guessing, and surface them to me.
5. Tell me what was created / updated and why in a short summary: one line per item. I learn from the same patterns, so the recognition and reasoning is important here.

## Where do these skills and memories live?
This will be declared in an `AGENTS.md` file.
