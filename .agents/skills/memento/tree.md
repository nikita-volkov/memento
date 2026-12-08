# The tree

A repository starts as one node, its root, with the kind folders beside whatever else lives there. That is already the whole tree.

## What a node holds

| folder | holds |
|---|---|
| `facts/` | what was found to be true |
| `decisions/` | what the maintainer chose, and why |
| `autodecisions/` | what sessions chose on their own, and why |
| `specs/` | holistic designs; code and tests are their projection |
| `tasks/` | work granules, linked by `Depends:` |
| `research/` | raw material — local only, never in git |
| `code/` | the package of the node, when it is one |
| `modules/` | the child nodes |

Children sit in an explicit `modules/` container, so that `ls modules/` enumerates them without ambiguity. `code/` is optional: a node without one keeps its code where its toolchain keeps it. The standard folders are a floor and not a ceiling — a node may also hold fixtures, assets or build files. A kind folder appears when it has content; one that does not exist is an empty one.

## Where a claim lives

In the **smallest node whose subject covers its scope**; when no child covers it, one level up. The root is a node like any other.

A claim binds its whole subtree and never its siblings. Reading is lazy: the ancestors are read by index, and a file is opened only when a question touches it.

## Carving a node

Carve a child when the claims of one subject stop reading at a glance in the listing of their parent — when `ls decisions` needs skimming, or one tag dominates the folder. The subject gets a folder under `modules/`, and its claims move in. There is no number: judge the crowding.

- A thing two modules both build on is not lifted to their common ancestor. It becomes a module of its own, and both depend on it.
- Carving follows the placement rule, so it is a move of files. A session may carve on its own and records why as an autodecision.
- The maintainer carves by decision when the shape of the tree is itself a design choice, such as a vocabulary the modules are named by.

## What a module may depend on

A module depends on another when its claims, specs or code build on the other's.

- **Along its lineage, freely, in both directions:** ancestors and descendants at any depth. Code that wires several modules into one program lives at their common ancestor.
- **Across branches, only on** a sibling, a sibling of one of its ancestors, or **a unit a branch has offered**. Anything else inside another branch is the internal structure of that branch, free to change without notice. Seen from another branch, a module is its whole subtree, except what it chooses to show.
- **A branch offers a unit by a decision of its own.** A node declares that certain modules nested inside it are for others to depend on. Until it does, they are its internals.
- **One way across branches.** Two branches depending on each other are one subject split across two folders.

Depending is not binding. A module that depends on another takes the claims of that other as the contract of what it uses, not as rules for its own design. A reusable library meets a stricter test: its knowledge reads with nothing beyond the modules it depends on.

## A collection

A **collection** is a node whose children are modules of one kind, built the same way: the feeds of a venue, the codecs of a format. It is declared by a decision of its own, and that declaration is also the offer of every member.

- It holds what the family shares: the claims that bind all of its members, and code when there is any. A claim about the family lives there; a claim about one member lives in the member.
- It is the front door **for a reader**. Read its index to learn what the family has in common, run `ls modules/` to see its members, and open a member only when a question touches it.
- Its members stay public. A member may be depended on alone, and carved or lifted alone.
- Nothing in code is implied. Whether the package of a collection fronts the packages of its members is each project's choice.
