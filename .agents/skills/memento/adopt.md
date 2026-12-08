# Adopting the method in a repository

Adoption is one root decision and what follows from it. To adopt is to authorise the process of the method, standing: from then on a session creates a worktree, commits and lands facts, autodecisions and tasks on its own. Decisions and specs still wait for the maintainer.

## Steps

1. **Read what is there.** The constitution (`AGENTS.md`, `CLAUDE.md`), any decision records, docs folders, existing kind folders, hand-copied rules and skills.

   Done when you can say which documents restate the method and which record the circumstances of the repository.

2. **Write the root decision**, `decisions/this-repository-follows-the-memento-method.md`: the repository follows the memento method, and its local choices —
   - **the gate** a branch must pass before it lands: the test suite, unless the repository says otherwise;
   - **the delivery** that stays outside the repository: pushing and deploying are separate asks;
   - **the boundary of research**, where the repository has both raw material and test assets;
   - **how the maintainer wants to be worked with here**, when the constitution carries it;
   - **any deviation**, each as a decision of its own beside the adoption decision.

   Done when the maintainer has accepted it.

3. **Shrink the constitution to a pointer.** It keeps what is local — how to talk to the maintainer, operations the repository alone has — and says that the repository follows the method and where its skills are. The rules of the method leave it.

   Done when nothing in the constitution restates the method.

4. **Retire the hand-copied rules.** A decision or a skill that restates the method is deleted. One that records a circumstance of the repository stays, and is listed in the adoption decision. A reference to a retired claim is repointed to the adoption decision. So go ADR files and a context document: git history is the record of how a claim changed, and a view of the knowledge base maintained by hand drifts from it.

   Done when no file restates the method and no link points at a retired claim.

5. **Bring the existing claims into the file format**, by script and in the same commit: frontmatter with `tags` taken from the old tags line, and `settled` taken from the commit that introduced the file — for a fact, from the latest date in its evidence. The script is raw material: it stays in the local `research/` of the repository and is not committed. List every claim where the derivation was ambiguous; the maintainer settles those.

   Done when the script of the audit reports no missing frontmatter, tags or settled date.

6. **Run the audit**, the `memento-audit` skill. Fix what is mechanical; report the rest.

   Done when every finding has a disposition.

7. **Land by the method:** the gate, the commit, the landing. An empty repository has neither a branch to fork nor a gate to pass: its first commit is made on the main branch.

   Done when the main branch holds the adoption decision and the pointer constitution.

## The first session after adoption

It has only the kind folders to go on. Reading the adoption decision first tells it what is local.
