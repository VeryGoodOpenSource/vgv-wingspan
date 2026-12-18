# Changelog

## [0.2.0](https://github.com/VeryGoodOpenSource/vgv-wingspan/compare/v0.1.0...v0.2.0) (2026-12-18)


### Features

* capture session learnings into the project's agent docs ([#348](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/348)) ([3dd3bf4](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/3dd3bf4763ef80532d0241f9ea6822072752f951))
* git-ignore review reports instead of deleting with rm -rf ([#329](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/329)) ([baa6410](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/baa641018f1ddc3d5f48aed24a8b428884a9ab99))
* **plan:** let users read the plan in the session before choosing a next step ([#326](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/326)) ([4b834a4](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/4b834a48ddf3eddd4ad5736436de24ca9d7a0e6d))
* read the project's AGENTS.md alongside CLAUDE.md ([#319](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/319)) ([0594b86](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0594b86c48e0d8eb2190b0a33941fab89705c536))
* **review:** give each review agent its own lane ([#343](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/343)) ([4259de4](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/4259de45a814363b0e57d91eb14de3fba3a83d18))
* **review:** separate reading scope from finding scope ([#325](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/325)) ([c2e89a5](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/c2e89a5571987d2d44fdb5c2cd2dc9cd9a7c83c6))


### Bug Fixes

* make the recommendation hook pass validation ([#338](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/338)) ([969f7bf](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/969f7bf84cc5d674805b28a4bef5c67371582885))


### Refactors

* reference shared files through ${CLAUDE_PLUGIN_ROOT} ([#333](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/333)) ([fd9adfc](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/fd9adfcbd270e11f10a8357dfb60b7e7fc3906f5))


### Miscellaneous Chores

* clear the remaining Validate findings ([#340](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/340)) ([da015fd](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/da015fd9dade5f921d7809db91bb7bf127bc4770))
* move test scripts out of the plugin folder ([#335](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/335)) ([eb80bce](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/eb80bce25c9f3ac81d420b29957e8cdc92c218bb))
* narrow the allowed-tools grants in skills ([#339](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/339)) ([088b4a4](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/088b4a46623d985c2d6f6b607b76df4a8e6a50ed))

## [0.1.0](https://github.com/VeryGoodOpenSource/vgv-wingspan/compare/v0.0.5...v0.1.0) (2026-11-25)


### Features

* add agent mode to run skills without a human ([#307](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/307)) ([89af63a](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/89af63a69462d0fc44002c81ae9d716c61ece35e))
* add intelligent conflict resolution to rebase skill ([#173](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/173)) ([e5c0355](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/e5c0355a5ded52adee0f4c8360ed861c1993ee36))
* **build:** apply review findings without asking ([#279](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/279)) ([4729df9](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/4729df9374749198d81f7e9f685641fb1aa65a93))
* **build:** run all phases unattended after one approval ([#291](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/291)) ([6b87035](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/6b8703588c101d5e692d13de176b043285b717b4))
* **build:** scale the final review to the change ([#317](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/317)) ([991d731](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/991d731cbd0a72696ea91c30cc4b910eea101bb7))
* **evals:** add the skill eval suite and the checks that guard it ([#273](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/273)) ([851be5b](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/851be5b4e57ec3bfb22c0b5f34af2ba297b1d42a))
* **evals:** measure the turn after the question ([#276](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/276)) ([cd236e3](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/cd236e34bfd0e1558b55799607190f8b06894897))
* **hooks:** recommend the android-cli plugin ([#308](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/308)) ([debea97](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/debea978d70f9be62033aed86a9c9db96ca38e48))
* let /plan and /build work from a GitHub issue ([#306](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/306)) ([5431c60](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/5431c607cf7ee11d4a97ed8f83cb616e728418bf))
* publish a brainstorm as a GitHub issue and plan from it ([#241](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/241)) ([866ae4c](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/866ae4cb55e4fded234450a5e87f0e9a5e568688))
* recommend the Xcode plugin and let /create detect it ([#312](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/312)) ([32f2baa](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/32f2baa21dee432a3d0b4efc23cfa8941f0e50ad))
* **review:** require a verbatim quote for every finding ([#282](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/282)) ([062bb06](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/062bb0683177148feb1267356ff23685c1441940))
* **review:** run review agents headless with a self-contained output contract ([#283](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/283)) ([e1d9298](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/e1d92982afafc19287ef49b51a31272b486e4a50))
* support AGENTS.md standard by splitting CLAUDE.md ([#231](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/231)) ([a80de07](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a80de07eba6ec307a3678c23b025bf129921befd))


### Bug Fixes

* **build:** open the PR without calling /create-pr ([#281](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/281)) ([0e58da6](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0e58da67a88a4b4930b077dc610605d87a2c0db5))
* **build:** set back a Done marker a phase never committed ([#309](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/309)) ([bfb39b4](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/bfb39b48332c4a78cc1ae5d39d7e893ab4144ac6))
* **hooks:** quote CLAUDE_PLUGIN_ROOT in the recommend-plugins hook ([#299](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/299)) ([9c1e853](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/9c1e85352ffaf42b8a54febd615a371ac0de7b43))
* **plan:** say phased restructure ships as one PR ([#280](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/280)) ([38ff125](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/38ff125313dbcb17ec79b5def156e0993eac8b29))
* **skills:** hold the contracts and the gates the evals found giving way ([#274](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/274)) ([0e31270](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0e312709bebc12fa3750f15ce5a8247fcd8bccd4))


### Refactors

* merge plan-technical-review into refine-approach ([#315](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/315)) ([01cffbd](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/01cffbd130dc165b18656f5e5239a248fa3143ca))
* prep skills and agents for Claude 5 models ([#244](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/244)) ([b6c8648](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/b6c86488acc82eb4f21111071e2b256ddfcb8157))
* turn elements-of-style into a shared reference ([#314](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/314)) ([0024891](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0024891274f5df79544450c993fb0545b279a9ab))


### Miscellaneous Chores

* add listing metadata and README banner ([#311](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/311)) ([0f7d9be](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0f7d9be658885a07b4055f8bf4406b1eaa3723b5))
* drop bundled context7 MCP server ([#260](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/260)) ([b5cc9b8](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/b5cc9b842d846aab2f82cd638447cf453c6763d8))
* move the plugin into plugin/ and keep evals outside it ([#313](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/313)) ([5a7a93c](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/5a7a93c5fbce851a3066fb2c799d1b79ce40a878))
* update contact email to tools@verygood.ventures ([#239](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/239)) ([a17bfad](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a17bfad52bbfc0b9dacc3ea798f82071957dbdfb))
* use standard 0.x versioning ([#246](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/246)) ([c48fa08](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/c48fa081eb9d4044ac4deb6b27589363f5b204db))


### Docs

* note PR titles must follow conventional commits ([#247](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/247)) ([19e0695](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/19e0695accb8b9db0be0235ecdfb7fcb23106820))
* prepare README for the Claude plugin directory ([#316](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/316)) ([c5428f5](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/c5428f5b0c5365b90028ff434be4da1bd6ea8ec4))

## [0.0.5](https://github.com/VeryGoodOpenSource/vgv-wingspan/compare/v0.0.4...v0.0.5) (2026-07-15)


### Bug Fixes

* correct stale plugin and marketplace names in Flutter recommendation ([#222](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/222)) ([325f33e](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/325f33eb532abb3184bb31abe433b6fdc1061d19))

## [0.0.4](https://github.com/VeryGoodOpenSource/vgv-wingspan/compare/v0.0.3...v0.0.4) (2026-07-07)


### Features

* **agents:** discover companion-plugin skills in review agents ([#215](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/215)) ([d26b283](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/d26b2834b9b5d7c3fa4634baf696263c5ae22d3b))
* **agents:** preload elements-of-style skill into prose-heavy agents ([#207](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/207)) ([ae25263](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/ae252635e1565a08717d50e14421dc719f1af8bf))
* **build:** loop-until-verified ship gate for build and hotfix ([#216](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/216)) ([ab0fd18](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/ab0fd180292d809da8442ba0f13a5c8796d49516))
* **build:** surgical-diff + YAGNI gate before ship ([#213](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/213)) ([f2b2b0f](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/f2b2b0f30e4e4be263ae4c8814ecda98d5259e70))
* **plan:** add machine-checkable success-criteria gate ([#209](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/209)) ([65e6347](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/65e6347747012d7e457b537c152aee29f8428883))
* **plan:** merge plan-technical-review into /plan and split work into phases ([#219](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/219)) ([fef4286](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/fef42866721fa26dcbb7aef0fea2993d79d1f888))
* **review:** add option to file findings on the PR as comments ([#214](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/214)) ([91fe71b](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/91fe71bb96adff1fc52b0c2f99b2acad21fc6c21))
* **review:** consolidate output into one numbered report with best-practices checks ([#210](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/210)) ([47774b2](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/47774b248f7de906c8fa9becba80de1bdd1ca2d4))


### Bug Fixes

* make /build handoff command single-click copyable  ([#166](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/166)) ([4b0759c](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/4b0759c56e8491b26ff055fcdcdf9252b1338ac5))


### Refactors

* **skills:** remove create-branch and create-commit skills ([#212](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/212)) ([7691c77](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/7691c7786cd787fae04f247dfc71ce06a53a0c72))


### Docs

* adopt community docs from vgv-ai-flutter-plugin ([#211](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/211)) ([559f5ee](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/559f5eefba3e1d9ee3b5d9b64aa1de06bfa07a5d))

## [0.0.3](https://github.com/VeryGoodOpenSource/vgv-wingspan/compare/v0.0.2...v0.0.3) (2026-06-19)


### Features

* **debrief:** generate issue previews from action items ([#186](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/186)) ([2075131](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/207513101e240c4f1a0dfa852b5800e6c9aaa8b9))


### Bug Fixes

* pass absolute report paths to review skill agents ([#177](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/177)) ([941c9f8](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/941c9f80a29e55c74dbc55efcf3566ac987ad195))
* **skills:** align frontmatter with latest standards and wire $ARGUMENTS ([#187](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/187)) ([542ce83](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/542ce83fccff02cac7add8793cc9ca9891f75ae0))
* validate-and-fix should prefer MCP tools over shell commands ([#193](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/193)) ([580d24e](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/580d24eab1f8afe327716777d881bc9ea5923dd9))
* vgv-wingspan installation command on README ([#196](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/196)) ([a0b5bee](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a0b5beea65ae788fbd84de925e2d4777295684da))


### Docs

* clarify in-session plugin install steps in README ([#197](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/197)) ([dad78c4](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/dad78c42d89addfd2f35e3e646a3a6d919473515))
* fix marketplace name in documentation ([#190](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/190)) ([15c1782](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/15c1782aadc7ababa239f6a06be64f533f7e2322))

## [0.0.2](https://github.com/VeryGoodOpenSource/vgv-wingspan/compare/v0.0.1...v0.0.2) (2026-04-22)


### Features

* add /build step with agents to review architecture and testing ([#14](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/14)) ([dca1a16](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/dca1a166ef105283da43c31870121e93d283c62a))
* add /create skill to route project creation to companion plugins ([#88](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/88)) ([145e703](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/145e703e00e57185af3c8b3d1a21e81507ad2a5a))
* add /create-branch skill for workspace setup ([#36](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/36)) ([a94f6c3](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a94f6c305790776255ce6d127450ae482f0e93cf))
* add /hotfix skill for emergency fix workflow ([#76](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/76)) ([6ccdb2b](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/6ccdb2bd74ecd49d8c8f09d3c47815bffc07f140))
* add /plan skill and other needed skills/agents ([#9](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/9)) ([50bfe13](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/50bfe13a6a57030ab8f2cfa57ded0a6ee8c5229a))
* add /review standalone skill ([#72](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/72)) ([edcce2b](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/edcce2b884046395156fe9c91607a112b77e0bcf))
* add argument-hint to skills that accept arguments ([#73](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/73)) ([1f24ad7](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/1f24ad7f4d430bcf607e4c380b6ddb9013735308))
* add Cursor plugin support ([#17](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/17)) ([ec84f80](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/ec84f807fddcdba937ca86c74a3cd2d86351d618))
* add dart analyze post-edit hook ([#50](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/50)) ([a0606d9](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a0606d9759e20c23d8183f55a5efdd1fc568f21f))
* add dart format post-edit hook ([#51](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/51)) ([c283019](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/c283019ee000655072e37007d52f8ea3939b7596))
* add flutter-codebase-reviewer-agent ([#5](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/5)) ([0151d9f](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0151d9fc9ff929be557476a73dc1ef8f34f7c3d7))
* add ideate primary skill ([#1](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/1)) ([cad68ad](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/cad68ad5f6b3d3f262ada3fb79ae590babcdbf43))
* add MCP definition for Figma and Dart ([#8](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/8)) ([24cf7f7](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/24cf7f7f8b6f8b26a13ace715ddc0aeefb9b814a))
* add plan-splitting agent to detect and split oversized plans ([#60](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/60)) ([37bed61](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/37bed61c8f1a608047e2085b45fbb54072bc8f2f))
* add rebase hook ([#90](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/90)) ([059ffa5](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/059ffa54d75f07cb0c11202a8e102827f359666b))
* add refine-approach skill ([#2](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/2)) ([4563ce1](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/4563ce155566fa5d2a5570edada7583dfb358d12))
* add review agents for plan skill ([#11](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/11)) ([7000fee](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/7000feeb36779057b97a924253791f3dcb3c9cda))
* add very good cli mcp ([#39](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/39)) ([3b3e816](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/3b3e816fd8db8055a68de4e7ed1ed19f6ab1d98d))
* added minimum agent for pr review ([#37](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/37)) ([3b70ea6](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/3b70ea693492bece213cd3d59af4e07d8d24a71c))
* agents full report vs summary ([#32](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/32)) ([d2b3199](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/d2b3199e7858ae9e1d424873f48e547b03c8c610))
* Clear Context and X ([#69](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/69)) ([0639d80](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0639d80e676b598539b4e4c6c13554625eb01ad3))
* create /debrief skill ([#77](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/77)) ([b43af9c](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/b43af9cd4b78c265957eb91c5104fb9c21625f8e))
* extracted shared clear context handoff to shared reference ([#156](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/156)) ([44e4246](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/44e4246593f55adccc7c13bab460c18a2ac10a72))
* extracted shared review consolidation to reference ([#155](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/155)) ([2fb2b60](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/2fb2b60f6caf2d255666ff63f93c2c3b119b4974))
* init CLAUDE file with basic context ([#7](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/7)) ([33132ab](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/33132abbcee80ad5696cd242f28474e4b89854fe))
* make wingspan tech-agnostic ([#61](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/61)) ([b74c453](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/b74c453a599dad99a5746d95f124a53323e4ec56))
* mark recommended default options in AskUserQuestion calls ([#131](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/131)) ([f9878f2](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/f9878f2654614bc9250208b12b6786f4b3d33f98))
* marked skills whether they can be triggered by the user or not and allow to clear context ([#75](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/75)) ([490383d](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/490383dca54e33cf045baf1ca985cfc9b41c26b7))
* moved branch scope detection to scripts ([#159](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/159)) ([6ff8325](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/6ff8325bd804a8880f2a38981c95ea0a453464e7))
* moved extensive, minimal and standard templates to shared references ([#158](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/158)) ([570605d](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/570605deeb48fd725c1c4003d21069136578b8da))
* moved review-agent instructions to shared file ([#154](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/154)) ([f7dabbf](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/f7dabbf2f10b818923dea5ae70ec69ef52a7e1c6))
* moved validation pattern to shared reference ([#157](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/157)) ([a124bb8](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a124bb8deae54575120ec2e9bf057cac00ca462b))
* offer user to navigate from /ideate to /plan ([#12](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/12)) ([dfd2444](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/dfd244464f5a5105d40337e05fd26b0768b92a8d))
* optimize model and effort settings across agents and skills ([#133](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/133)) ([351b776](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/351b77619202f447fda5ac33ef927a2658e7950c))
* recommend vgv-tech focused plugin ([#62](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/62)) ([5d8235e](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/5d8235ebe4a43952570aeb6e4a48105f37b32925))
* **skills:** add /create-pr skill ([#92](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/92)) ([a38ee60](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a38ee603590d6f759d5b73c286f748ab7352fce8))
* tight prose from skills to reduce token usage ([#162](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/162)) ([2674b29](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/2674b29ce0b16d4d19004a0ca8141efb03032ad8))
* update installation instructions for plugin usage ([#49](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/49)) ([d5ea407](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/d5ea407b79bb755cc364d2a2a61e5cad1e853071))
* very good scaffolding ([#42](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/42)) ([c8f7eb6](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/c8f7eb61da036544d62d4ef03d4551821bc71005))


### Bug Fixes

* add missing argument-hint to 3 skills ([#84](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/84)) ([416b200](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/416b200c72160636175da1a2376525c78a253e30))
* add trigger phrases to skill descriptions ([#83](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/83)) ([32d2caa](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/32d2caa2e0858c538fa4bc632464f4f64cc27883))
* added plugin root and permission to skills scripts ([#175](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/175)) ([a6561eb](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a6561eb9c86a29be41dea0b0d85354f194b71aa1))
* adjust logo resolution ([#6](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/6)) ([15503f7](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/15503f7369fa2e2a0c107beb929189056ec38907))
* allow multiple recommended plugins ([#101](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/101)) ([2d8d326](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/2d8d326ef0dbfe572d57b1618b6ac213540cb91d))
* bump patch for minor pre-major in release-please ([#149](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/149)) ([7436a4e](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/7436a4e3363b5ad737a415939dda9c70a8e19901))
* debrief skill wrong location ([#93](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/93)) ([20cddda](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/20cddda81cdcbd6c5689e3217b39b24966617a4c))
* gitignore, duplication and marketplace version ([#128](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/128)) ([c5ea08b](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/c5ea08b4c5a731b9fa50e37fa8e00f89c6d2b335))
* ideate should open a new project ([#113](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/113)) ([e45a3fb](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/e45a3fbc4203f2ce137dd618eb11f5215b1873bb))
* include brainstorm doc path in clear context handoffs ([#119](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/119)) ([#132](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/132)) ([73bb49f](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/73bb49f4025cf9822d10f5e11c22472e848f30ae))
* minor fixes and improvements ([#126](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/126)) ([574347c](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/574347ccb83bdf933dec7f28d7f9c864c1920d19))
* not detecting relevant workflow documents ([#112](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/112)) ([5a2a8f9](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/5a2a8f91ba11cccfb5388cf85bd37d6a796b0eef))
* prevent duplicate "Other" / "Something else" options in brainstorm ([#130](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/130)) ([fee9662](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/fee96622d946e93f1b406b22c983dd9c28324ab3))
* recommend hook cover plan and brainstorm ([#139](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/139)) ([81ace69](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/81ace692f511f56993b74a78c386f95cfd1c8f67))
* remove unused Figma MCP server configuration ([#170](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/170)) ([57ec8ed](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/57ec8ed7c431bad52c4a970536b43365e372e0ab))
* show pre-tool narration instruction to the user before Context7 tools usage ([#111](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/111)) ([7b309c8](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/7b309c84576ba4a406694f2937361cc9e69e0d8d))
* simplify shell commands in skills to avoid permission errors ([#165](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/165)) ([2e5a660](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/2e5a6604322e2ebce6ba42d4420a2fe19765e837))
* **skills:** use space-separated allowed-tools format ([#138](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/138)) ([9f0e22b](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/9f0e22bfb4c7fa21f261f4e372568511b82d6ace))
* updated marketplace for very_good_ai_flutter_plugin ([#64](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/64)) ([935c0af](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/935c0af1a3fca1aeee5894ca38e90b6e7814dc90))


### Refactors

* align skills with agentskills and anthropic best practices ([#129](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/129)) ([6b776a2](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/6b776a268b453d16e5a8972b705af28f99482ae7))
* merge brainstorming skill into ideate ([#23](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/23)) ([298e3b7](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/298e3b757f97bcb781329f4b7ca85dc823800265))
* reduce redundant codebase-review-agent runs across workflow ([#29](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/29)) ([f5ce257](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/f5ce2570ae5110f1e82e134cb818429971d3e369))
* rename ideate skill to brainstorm ([#33](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/33)) ([f5d40d4](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/f5d40d4eae9a945f33526385468e1920e474c141))


### Miscellaneous Chores

* add initial CHANGELOG.md  ([#150](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/150)) ([15effc3](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/15effc3cd52e3b38b08801d9ae08877a367180c1))
* add LICENSE ([#146](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/146)) ([5adff35](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/5adff359954ff99bb669826886dd599e38f01cee))
* add SECURITY.md ([#97](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/97)) ([8880dd5](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/8880dd5653c642b8a3a5cf04bd77bc9c97ab2160))
* align output directory names between CLAUDE.md and skills ([#57](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/57)) ([0aebaac](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0aebaacd71652b5b0f4759fc32020e6956175bf1))
* complete transformation of Wingspan into tech-agnostic ([#68](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/68)) ([995b684](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/995b684fb7975011320031869382a4e8d811dd45))
* **deps:** bump DavidAnson/markdownlint-cli2-action from 19 to 23 ([#123](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/123)) ([d80750e](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/d80750e8747b4da2bde8568711105a2762fc5eaa))
* generalize flutter-specific language in tech-agnostic agents ([#110](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/110)) ([bf44253](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/bf44253f170eb7b4979ab1707b02ebaf262a6bde))
* initial commit ([1915bfa](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/1915bfa99f3cb6f6a3403f074ff6908b5240ddb4))
* move hotfix under skills folder ([#98](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/98)) ([551a46c](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/551a46cd52198c4f1f8eb372f967a68e6e291da6))
* move to canonical folder structure ([#85](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/85)) ([3b5cef4](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/3b5cef40e84b17b4165274a242e8e36735395c70))
* remove Cursor support (for now) ([#67](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/67)) ([a23c671](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/a23c671dc97c699aa3c73606520013e448a53c8f))
* remove unnecessary marketplace ([#142](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/142)) ([8949d25](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/8949d2512089434d2782b0fa1a406a252f8f591c))
* review from Claude Code ([#13](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/13)) ([dca46e3](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/dca46e39069d3bd392de04ab02bb2a05afa8f39e))
* set release-please version to 0.0.1 ([#148](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/148)) ([b050bfe](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/b050bfea51f19d7abe5d1afd33ea78396583d95b))
* update installation instructions ([#18](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/18)) ([c91c0e2](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/c91c0e2a3b462189802e2907f053def45d517728))


### Docs

* add contributing guide ([#120](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/120)) ([bb39f6e](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/bb39f6e9b5459a89b6802bbe436ed3557d8226d6))
* add one-line terminal install command ([#176](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/176)) ([e957047](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/e957047d69fe273016fb225e19faa10d7ab8ed11))
* added hooks documentation ([#100](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/100)) ([6318d32](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/6318d32d204cd7f58ff8200be248216822821232))
* fix missing backtick in README ([#151](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/151)) ([28e40c5](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/28e40c5f2ce1b082ec5766a811a339915ec9a76a))
* optimize assets ([#118](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/118)) ([9ffd38b](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/9ffd38b9445783190b321da0ce14bb271f52c205))
* **readme:** add create-commit and create-pr to skills reference ([#134](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/134)) ([0495ffd](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/0495ffd44d0c3a9db266fdb99e00151d6967c752))
* update CLAUDE.md agent list and align deprecation check wording ([#87](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/87)) ([b5bdd51](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/b5bdd51f4ac5c9e15f88da2e6e4d00ff681f7cc7))
* update installation steps ([#117](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/117)) ([f5c270b](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/f5c270b910cbfc9d4f25721deac15abfd7e3b5c3))
* update phases ([#137](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/137)) ([f518409](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/f51840929db6c9ad985aa87bb3d639c9a1e94a89))
* update to vgv-wingspan ([#144](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/144)) ([47b8881](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/47b888163ac95a327728e11d1e0912308de9af9e))
* updated readme with instructions on how to start using it and descriptions of each skill ([#79](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues/79)) ([3c34346](https://github.com/VeryGoodOpenSource/vgv-wingspan/commit/3c34346f25b639ce561cf5acaa1aa974fdb4ac1e))

## 0.0.1

- Initial release.
