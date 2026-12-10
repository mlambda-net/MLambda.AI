# MLambda.AI

Samples of AI written in the Hilbert language family: agents, machine learning, reinforcement learning, minds and
theorem proving. Documentation explains how each one works.

Every sample is real Hilbert source. The native Hilbert compiler lowers it, and an Aleph host runs it. Its Dream scenes
assert what it does. Nothing here is pseudocode. The theorems of every `.hp` are proved by the kernel as the sample
runs, and a scene fails when one is not.

## How a sample is made

Each sample is a native Aleph package under `src/`, and its scenes are a package under `test/`. A sample splits four
ways:

| Part | What it is |
|---|---|
| Hilbert | `formulas/*.hb` (maths, over Hilbert.Tensor), `rules/*.hs` (every inference, as Shin laws), `rules/*.hp` (proofs), `agents/*.ha` (BDI agents), `plans/*.hk` (plans) |
| Aleph | the host: it asserts what it reads into an engine, asks the engine, and prints the answers (traits and instances) |
| Dream | `test/<Sample>.Scenes/Scenes/*.dm`, every test |
| Tav | the prompts a language model is asked (Airline only) |

The Hilbert sources are compiled before every build by the generators named in the package's toml:
`mlambda-hilbert-compiler`, `mlambda-hilbert-embed` (data, plans, and the texts the prover reads) and
`mlambda-tav-compiler`.

## Build and run

You need the Aleph SDK and a MLambda.Genesis checkout (the workspace's `family`), whose packages the samples depend on.

```bash
aleph test --project src/MLambda.AI.Logic                 # a sample's own build
aleph test --project test/MLambda.AI.Logic.Scenes         # its scenes
aleph run  --project src/MLambda.AI.Logic -- animals      # animals|families|chains|worlds|counting|sorts
aleph run  --project src/MLambda.AI.Agent -- thermostat   # thermostat|collector|cleaner|agency
aleph run  --project src/MLambda.AI.Minds -- duty         # traffic|duty|knowledge|mind|deadlines
```

The samples that compute over tensors run on the machine's GPU through Fusion (Hilbert.Host). On Linux they are linked
against the system's glibc (`[platform.linux] link = "dynamic"`) so that Fusion can open the vendor's driver. `aleph run`
cannot do that, so build them, then run the program:

```bash
aleph build --project src/MLambda.AI.ML -o ml && ./ml line                    # line|perceptron|classifier|nearest
aleph build --project src/MLambda.AI.Learning -o learning && ./learning cliff # bandit|cliff|identities
aleph build --project src/MLambda.AI.Maths -o maths && ./maths linear         # algebra|calculus|solve|linear|proof
aleph build --project src/MLambda.AI.Actuarial -o actuarial && ./actuarial
```

The same goes for their GPU scenes (`test/*.Scenes.Gpu`): `aleph build --test --project … -o <program>`, then run it.
A CPU runner has no device, so CI skips them (`[ci] skip` in `MLambda.AI.toml`).

What a logic sample prints:

```
What is fluffy?      cat animal
  'animal' is in that list and nobody put it there.

And the theorems (Animals) -- proved by the kernel as this runs:
  Proved   what_is_known_is_so
  ...
```

## The samples

| Sample | Subject | Hilbert |
|---|---|---|
| [`MLambda.AI.Logic`](src/MLambda.AI.Logic/) | theorem proving: arithmetic, modal and sortal logic | `.hs` `.hp` |
| [`MLambda.AI.Agent`](src/MLambda.AI.Agent/) | BDI agents | `.ha` `.hs` `.hp` |
| [`MLambda.AI.ML`](src/MLambda.AI.ML/) | machine learning, on the GPU | `.hb` |
| [`MLambda.AI.Learning`](src/MLambda.AI.Learning/) | reinforcement learning, on the GPU | `.hb` `.hs` `.hp` |
| [`MLambda.AI.Minds`](src/MLambda.AI.Minds/) | modal logic: time, duty, knowledge, belief, mental states | `.hs` `.hp` |
| [`MLambda.AI.Maths`](src/MLambda.AI.Maths/) | mathematics: algebra, calculus, linear algebra, proof | `.hb` `.hs` `.hp` |
| [`MLambda.AI.Actuarial`](src/MLambda.AI.Actuarial/) | house-purchase risk, from `houses.csv` | `.hb` `.ha` `.hs` `.hp` |
| [`MLambda.AI.Airline`](src/MLambda.AI.Airline/) | an LLM assistant held to policies as deontic norms (Moffatt v. Air Canada) | `.hs` `.hp` `.ha` `.hk` + Tav |

`MLambda.AI.Actuarial` is the capstone: three agents, one real house, one verdict. Read
[docs/actuarial](docs/actuarial/) last.

`MLambda.AI.Airline` is the sample that talks to a language model. In Moffatt v. Air Canada (2024 BCCRT 149) a
chatbot promised a bereavement refund that the written policy did not allow, and the airline was held to it. Here
DeepSeek reads the message and phrases the reply, and nothing it says commits anyone:

- `rules/Policy.hs` is the policy expert. Every policy is a norm of deontic logic, read over ideal situations:
  `O(airline) refund` under REF-1, `F(airline) bereavement_fare` under BRV-2. CHAT-1 forbids the assistant to promise
  what the airline is not obliged to give.
- The expert is temporal too. A question is a trace of moments ("fly on RFD512, then ask for a refund"), and flown is a
  fluent that persists. The expert derives what a step ends (`O refund U fly`) and what is never owed again
  (`G ¬O refund`).
- `rules/Policy.hp` proves axiom D, that flying leaves a trip flown, and the norms the Moffatt case turns on.
- `rules/Reading.hs` decides how the model's answer is read: a closed vocabulary, and a promise kept exactly as
  written. It also decides how a message is read when there is no model.
- `agents/Assistant.ha` chooses between answering, asking for a booking and declining.
- `plans/Reply.hk` fixes the order: review the draft, phrase the norms, fall back to plain wording, print. `Steps.ai`
  runs it.
- The prompts are Tav templates (`Templates/`), and every reply prints the norms it rests on.

The case study [docs/airline](docs/airline/) explains the rules and adds the temporal logic step by step. It then goes
through a recorded session in which someone tries to trick the bot into a refund.

The sample needs a DeepSeek key in the environment variable `LLM-API` (or `LLM_API`). The endpoint is a constant in
`Llm.ai`. The model is a trait (`Llm`), so its scenes use a fake one, including a model taken over by a prompt
injection, and replay the recorded session.

## The C# that was

The samples were C# projects over the Hilbert MSBuild targets. That code, its xunit tests and the .NET build files are
kept in [`old/`](old/) for reference. The scenes under `test/` replace the tests, with three changes:

- Learning's identities are stated over integers, not rationals.
- Sarsa's path length is not asserted; that it reaches the goal by the far row is.
- The C# linarith tests over Double are dropped.

## Where to start

- New to all of it: [docs/hilbert/01-what-hilbert-is.md](docs/hilbert/01-what-hilbert-is.md)
- Ready for a sample: [docs/L1-novice/logic.md](docs/L1-novice/logic.md)
