# List of fingerprints

**DRAFT. This list is not final: entries may still be added, replaced or removed.**

The same fingerprints as in `MANIFEST.sha256`, with what each one belongs to. The tests are described in `README.md`. The hashed files themselves are not in this repository.

| Name | SHA-256 | Test | What was hashed |
|---|---|---|---|
| `reach-v1.list` | `4936c3ad4653c3a31fd45f40b5ba7070fc331de75b390e3ee34fab6eae93c7d5` | Deadly earthquakes | a list with the SHA-256 of 336 files |
| `reach-v1.addendum-1` | `11da060e898019e08ccfee2672a123a1541c794dad2a3fb768fbce7e5835d8f3` | Deadly earthquakes | one text: addendum 1 |
| `reach-v1.addendum-2` | `5b7d81da5f74b07c5b79aefbb85ab9d9253350d6a784b5b7744a68f40279bc38` | Deadly earthquakes | one text: addendum 2 |
| `reach-v1.addendum-3` | `b907e8c73d51bea67248d9f1db36b1da893bb2e2b6093825fe9d299d39344166` | Deadly earthquakes | one text: addendum 3 |
| `ocean-v1.list` | `e80988d19f303ed35b6d3baf4f203f8158df457ee4c2cbe5bf4401a0ffb9d05e` | Ocean faults | a list with the SHA-256 of 37 files |
| `ocean-v1.addendum-1` | `a0a13126dd9f3c1b9581dfc503c1bc1f89349d2905c8cef79ad5d53b55c3880d` | Ocean faults | one text: addendum 1 |
| `ocean-v1.addendum-2` | `076d33fb6be9ca5fc74a53c8722f6f71fca8cc8b2e88b0fc136a4a1ddbad617d` | Ocean faults | one text: addendum 2 |
| `repeats-v1.list` | `4d997d7baf7d114c5ed37bf4a41419f4e6be8e70dff43a42bff39e3fdaf0a4f9` | Early repeats | a list with the SHA-256 of 22 files |
| `repeats-v1.addendum-1` | `d62ab3b522b0ccfad31ee17de0200d8ffa425e46ba18a6c36eecdd5173ea0969` | Early repeats | one text: addendum 1 |
| `official-v1.list` | `837331a6be1a370309f67b7941e4b3d11817be610a898c35f27c5cf86cb5ccaa` | Official probabilities | a list with the SHA-256 of 37 files |
| `official-v1.addendum-1` | `03e1962b571e31b89a58cea603d45ee78cd79113ed38f00f86e7d655bebbe42d` | Official probabilities | one text: addendum 1 |
| `world-v1.list` | `4dd3f6ff05914f654efd2b4742889eb3ecf3d33583354fd9b9a621015321a0c3` | Published probabilities, several countries | a list with the SHA-256 of 44 files |
| `world-v1.addendum-1` | `e4a1dadcff3bb1d997f65b31c36809d5f1f4290f1b26c940055c12ec50aaab2a` | Published probabilities, several countries | one text: addendum 1 |
| `slowslip-v1.page` | `49a0e9422478bb7c284cec806f999b0d85c8e11b8903c28480164e23d297c6a8` | Slow slip | one text: the rules; it contains the SHA-256 of 10 files |
| `slowslip-v1.addendum-1` | `5b8f6b0ca2fa17359f7d624111dd239e5a3c55b7fc38bbd407cf38272a361c51` | Slow slip | one text: addendum 1 |
| `all-tests.note` | `aa8593e140400c81511313d7bf074357bbea37875beb0dacd9987dfa0556a1b6` | All six | one text: a note that belongs to every test |

- **A list** is a text file with one line for each file of a test: its SHA-256 and its name. The files are the rules, the programs, the numbers and the trial runs. The fingerprint of the list therefore fixes all of them.
- **An addendum** is a later text that belongs to a test. It is not named in the list of that test, so it has its own line here. A test is to be read together with all its addenda.
- **v1** is the version of the test.
