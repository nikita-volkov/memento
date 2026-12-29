# Adopting the method in a repository

Adoption is an install, a constitution pointer and one conversion session. To adopt is to authorise the process of the method, standing: from then on a session creates a worktree, commits and lands facts, autodecisions and tasks on its own. Decisions and specs still wait for the maintainer.

## Steps

1. **Install the skills.** In the repository, `npx skills add -y nikita-volkov/memento@v<version>`, with the newest version of the method. It copies both skills into `.agents/skills/` and writes `skills-lock.json`. Commit them with the constitution of step 3.

   Done when both skills load in a session of the adopting repository.

2. **Read what is there.** The constitution (`AGENTS.md`, `CLAUDE.md`), any decision records, docs folders, existing kind folders, hand-copied rules and skills.

   Done when you can say which documents restate the method and which record the circumstances of the repository.

3. **Point the constitution at the method.** It says that the repository follows the method and where its skills are, and it keeps what is local - the things the method leaves to the repository:
   - **the gate** a branch must pass before it lands: the test suite, unless the repository says otherwise;
   - **the delivery** that stays outside the repository: pushing and deploying are separate asks;
   - **the boundary of research**, where the repository has both raw material and test assets;
   - **how the maintainer wants to be worked with here**;
   - **any deviation**, each as a decision of its own in `decisions/`.

   Done when nothing in the constitution restates the method and the maintainer has accepted it.

4. **Retire the hand-copied rules.** A decision or a skill that restates the method is deleted. One that records a circumstance of the repository stays. A reference to a retired claim is repointed to the claim or the constitution that covers its subject now. So go ADR files and a context document: git history is the record of how a claim changed, and a view of the knowledge base maintained by hand drifts from it.

   Done when no file restates the method and no link points at a retired claim.

5. **Bring the existing claims into the file format**, by script and in the same commit: frontmatter with `tags` taken from the old tags line, and `settled` taken from the commit that introduced the file - for a fact, from the latest date in its evidence. The script is raw material: it stays in the local `research/` of the repository and is not committed. List every claim where the derivation was ambiguous; the maintainer settles those.

   Done when the script of the audit reports no missing frontmatter, tags or settled date.

6. **Run the audit**, the `memento-audit` skill. Fix what is mechanical; report the rest.

   Done when every finding has a disposition.

7. **Land by the method:** the gate, the commit, the landing. An empty repository has neither a branch to fork nor a gate to pass: its first commit is made on the main branch.

   Done when the main branch holds the pointer constitution and the converted claims.

## The first session after adoption

It reads the constitution first: the harness loads it, and the local choices are in it.
