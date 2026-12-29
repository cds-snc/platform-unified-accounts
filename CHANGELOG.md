# Changelog

## [1.9.1](https://github.com/cds-snc/platform-unified-accounts/compare/v1.9.0...v1.9.1) (2026-12-29)


### Bug Fixes

* **deps:** update all minor dependencies ([#484](https://github.com/cds-snc/platform-unified-accounts/issues/484)) ([2485938](https://github.com/cds-snc/platform-unified-accounts/commit/24859389aaaf7cee78151b1cabb2ecdef50cd092))


### Miscellaneous Chores

* **deps:** update all non-major github action dependencies ([#482](https://github.com/cds-snc/platform-unified-accounts/issues/482)) ([35735b3](https://github.com/cds-snc/platform-unified-accounts/commit/35735b3d6e2aa4ca0cd162889913a08430e8df33))
* **deps:** update all patch dependencies to v1.27.5 ([#483](https://github.com/cds-snc/platform-unified-accounts/issues/483)) ([651cb94](https://github.com/cds-snc/platform-unified-accounts/commit/651cb9489000fe9f291c8816622981b3d3e3ef98))
* upgrade Staging GTM ID ([#480](https://github.com/cds-snc/platform-unified-accounts/issues/480)) ([b972e84](https://github.com/cds-snc/platform-unified-accounts/commit/b972e8468de76d98976d4f50674bdecdbb88551e))

## [1.9.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.8.0...v1.9.0) (2026-12-16)


### Features

* **analytics:** add GTM_ID to login task ([#477](https://github.com/cds-snc/platform-unified-accounts/issues/477)) ([d2b09d1](https://github.com/cds-snc/platform-unified-accounts/commit/d2b09d17b5c2d15f916b96f3923e65b75db0dc72))


### Bug Fixes

* the public WAF needs the SSRF body exclusion as well ([#479](https://github.com/cds-snc/platform-unified-accounts/issues/479)) ([c30a039](https://github.com/cds-snc/platform-unified-accounts/commit/c30a03901505ffa12c9da4c40bffa7cf18fbf0eb))
* **waf:** narrow the scope of the SSRF rule exclusions ([#476](https://github.com/cds-snc/platform-unified-accounts/issues/476)) ([26f1515](https://github.com/cds-snc/platform-unified-accounts/commit/26f151575eaa897d1a0e93c61a4e473a7aff5ece))

## [1.8.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.7.5...v1.8.0) (2026-12-15)


### Features

* maintenance page ([#466](https://github.com/cds-snc/platform-unified-accounts/issues/466)) ([70af1fc](https://github.com/cds-snc/platform-unified-accounts/commit/70af1fc6a99984da88b244c667b0ca65cb2db769))


### Bug Fixes

* **deps:** update all patch dependencies ([#473](https://github.com/cds-snc/platform-unified-accounts/issues/473)) ([03d1d46](https://github.com/cds-snc/platform-unified-accounts/commit/03d1d469e1256bc21a0820a97d992aa26d2a7c47))
* **deps:** update module github.com/aws/aws-sdk-go-v2 to v1.49.0 ([#469](https://github.com/cds-snc/platform-unified-accounts/issues/469)) ([0be5de0](https://github.com/cds-snc/platform-unified-accounts/commit/0be5de05d3866aff330184c0017524ee5bc6e61d))
* lookup CloudFront cache policy ID ([#468](https://github.com/cds-snc/platform-unified-accounts/issues/468)) ([0db8ee2](https://github.com/cds-snc/platform-unified-accounts/commit/0db8ee2f444497437df13d11a9378d34ba94c830))
* remove the PR review env SSM parameter ([#470](https://github.com/cds-snc/platform-unified-accounts/issues/470)) ([92e7854](https://github.com/cds-snc/platform-unified-accounts/commit/92e7854ed54cf591dd4ab8e7edfab19d674f9ad3))


### Miscellaneous Chores

* **deps:** update all non-major github action dependencies ([#474](https://github.com/cds-snc/platform-unified-accounts/issues/474)) ([cf951ac](https://github.com/cds-snc/platform-unified-accounts/commit/cf951aca7920be888ed827e8fff47c2b972b218f))
* **deps:** update module golang.org/x/net to v0.64.0 [security] ([#472](https://github.com/cds-snc/platform-unified-accounts/issues/472)) ([ab06df1](https://github.com/cds-snc/platform-unified-accounts/commit/ab06df14f6cbd791bf53962e6760a0d145d3de88))
* **deps:** update terraform aws to v6.75.0 ([#475](https://github.com/cds-snc/platform-unified-accounts/issues/475)) ([8fc4008](https://github.com/cds-snc/platform-unified-accounts/commit/8fc40080bff1859d00eaac525b2084d783ee783e))
* pin Terraform AWS provider verison ([#471](https://github.com/cds-snc/platform-unified-accounts/issues/471)) ([1cd057e](https://github.com/cds-snc/platform-unified-accounts/commit/1cd057e80ab09e4b1b2c20319e2114ef5e8d63cf))

## [1.7.5](https://github.com/cds-snc/platform-unified-accounts/compare/v1.7.4...v1.7.5) (2026-12-07)


### Bug Fixes

* **deps:** update all patch dependencies ([#464](https://github.com/cds-snc/platform-unified-accounts/issues/464)) ([eec8208](https://github.com/cds-snc/platform-unified-accounts/commit/eec82085a7ce048cf0a550e5502f8f11626c27b9))
* **deps:** update module github.com/aws/aws-sdk-go-v2/service/s3 to v1.117.0 ([#465](https://github.com/cds-snc/platform-unified-accounts/issues/465)) ([935a855](https://github.com/cds-snc/platform-unified-accounts/commit/935a855db3926ceed64f477a288307ab3b286be6))
* move signing keys and IdP certificate off 2048-bit RSA ([#461](https://github.com/cds-snc/platform-unified-accounts/issues/461)) ([4067417](https://github.com/cds-snc/platform-unified-accounts/commit/40674179c1140324d4ea6695d9730a59f7a6933c))


### Miscellaneous Chores

* **deps:** update all non-major github action dependencies ([#463](https://github.com/cds-snc/platform-unified-accounts/issues/463)) ([9be94a2](https://github.com/cds-snc/platform-unified-accounts/commit/9be94a26e55aa43d14c6f93a5ec752326ec6f780))

## [1.7.4](https://github.com/cds-snc/platform-unified-accounts/compare/v1.7.3...v1.7.4) (2026-12-03)


### Miscellaneous Chores

* remove secrets from workflows ([#459](https://github.com/cds-snc/platform-unified-accounts/issues/459)) ([c979642](https://github.com/cds-snc/platform-unified-accounts/commit/c979642f50f4981869789bd8745cd76de76f61ea))

## [1.7.3](https://github.com/cds-snc/platform-unified-accounts/compare/v1.7.2...v1.7.3) (2026-12-02)


### Bug Fixes

* switch to write-only SSM parameters ([#457](https://github.com/cds-snc/platform-unified-accounts/issues/457)) ([25453fb](https://github.com/cds-snc/platform-unified-accounts/commit/25453fb681ed7697f25427f01b3d4dae74f47af5))

## [1.7.2](https://github.com/cds-snc/platform-unified-accounts/compare/v1.7.1...v1.7.2) (2026-12-01)


### Bug Fixes

* create distinct IAM policies for idp and portal ([#446](https://github.com/cds-snc/platform-unified-accounts/issues/446)) ([9e5a256](https://github.com/cds-snc/platform-unified-accounts/commit/9e5a2565b90b0611a0bfd5814ed9940144dcde3d))
* **deps:** update all minor dependencies ([#450](https://github.com/cds-snc/platform-unified-accounts/issues/450)) ([4b843b0](https://github.com/cds-snc/platform-unified-accounts/commit/4b843b0e1f9649744afb58e9dcd8b16cbe5e1109))
* **deps:** update all minor dependencies ([#455](https://github.com/cds-snc/platform-unified-accounts/issues/455)) ([ce139d3](https://github.com/cds-snc/platform-unified-accounts/commit/ce139d3f9336a62d5d59ececdba412b4adac3cd1))
* **deps:** update all patch dependencies ([#449](https://github.com/cds-snc/platform-unified-accounts/issues/449)) ([50499ff](https://github.com/cds-snc/platform-unified-accounts/commit/50499ff2376f761d885e6ceb3d5f2aa9c9693bf3))
* **deps:** update all patch dependencies ([#453](https://github.com/cds-snc/platform-unified-accounts/issues/453)) ([4238713](https://github.com/cds-snc/platform-unified-accounts/commit/42387131418413869ae170c978caf2eb4c63ca52))
* **login:** add APP_HOST env var to login task ([#452](https://github.com/cds-snc/platform-unified-accounts/issues/452)) ([0a5241a](https://github.com/cds-snc/platform-unified-accounts/commit/0a5241a1337d8b06b5f0b05131e7e09ecd75f79d))


### Miscellaneous Chores

* **deps:** lock file maintenance ([#451](https://github.com/cds-snc/platform-unified-accounts/issues/451)) ([8cf13ed](https://github.com/cds-snc/platform-unified-accounts/commit/8cf13edecc261bcacdf1a001c0bef775dd4d7751))
* **deps:** lock file maintenance ([#456](https://github.com/cds-snc/platform-unified-accounts/issues/456)) ([ed75bb2](https://github.com/cds-snc/platform-unified-accounts/commit/ed75bb2f90b18f9835501c169454850d5c57ecc7))
* **deps:** update all non-major github action dependencies ([#454](https://github.com/cds-snc/platform-unified-accounts/issues/454)) ([3c8d996](https://github.com/cds-snc/platform-unified-accounts/commit/3c8d996e6f7d0c5f4b464473c69e44de2a8067f1))
* **deps:** update dependency go to v1.27.4 ([#448](https://github.com/cds-snc/platform-unified-accounts/issues/448)) ([796cb6b](https://github.com/cds-snc/platform-unified-accounts/commit/796cb6b64dc245bc0f170d802354222d4c8c87de))
* **deps:** update terraform github.com/cds-snc/terraform-modules to v14 ([#445](https://github.com/cds-snc/platform-unified-accounts/issues/445)) ([c6b4c48](https://github.com/cds-snc/platform-unified-accounts/commit/c6b4c48e94e40e2852f635d2fc9ee4bdd20dfff1))

## [1.7.1](https://github.com/cds-snc/platform-unified-accounts/compare/v1.7.0...v1.7.1) (2026-11-18)


### Bug Fixes

* require ElastiCache transit encryption ([#444](https://github.com/cds-snc/platform-unified-accounts/issues/444)) ([46021a3](https://github.com/cds-snc/platform-unified-accounts/commit/46021a37a0de0efc4ce3046dc679f4099ae9bdae))
* share concurrency groups for all environment workflows ([#442](https://github.com/cds-snc/platform-unified-accounts/issues/442)) ([b697cb6](https://github.com/cds-snc/platform-unified-accounts/commit/b697cb601d1182eeb70b12b96285bc0c3f94cf1b))

## [1.7.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.6.2...v1.7.0) (2026-11-17)


### Features

* add ability to disable EFS ([#441](https://github.com/cds-snc/platform-unified-accounts/issues/441)) ([3a94a27](https://github.com/cds-snc/platform-unified-accounts/commit/3a94a270c92ffd450c18a93603b0bf86a2f25ec6))
* add Route53 health check and alarm ([#438](https://github.com/cds-snc/platform-unified-accounts/issues/438)) ([368bc67](https://github.com/cds-snc/platform-unified-accounts/commit/368bc67170180d99f61886ee8bb96b2aeb53aeb3))


### Bug Fixes

* add email re-send path to email WAF rule ([#432](https://github.com/cds-snc/platform-unified-accounts/issues/432)) ([476fbaa](https://github.com/cds-snc/platform-unified-accounts/commit/476fbaae72a5a10decf6349d0b5e9b55e5a948d0))
* adjust how WAF rate limits are configured ([#428](https://github.com/cds-snc/platform-unified-accounts/issues/428)) ([815b69b](https://github.com/cds-snc/platform-unified-accounts/commit/815b69bbebd5438231876c545ceb0b46c7ecb7bc))
* **deps:** update all patch dependencies ([#436](https://github.com/cds-snc/platform-unified-accounts/issues/436)) ([5ac2cbe](https://github.com/cds-snc/platform-unified-accounts/commit/5ac2cbe92e271669d70af1f8abd30bce4d6c9630))
* **deps:** update module github.com/aws/aws-sdk-go-v2/service/ssm to v1.82.0 ([#437](https://github.com/cds-snc/platform-unified-accounts/issues/437)) ([778008f](https://github.com/cds-snc/platform-unified-accounts/commit/778008fa48ad0b951b171a347216dd3d77d0aa6d))
* reduce down to 10 rate limit rules ([#430](https://github.com/cds-snc/platform-unified-accounts/issues/430)) ([7c4a153](https://github.com/cds-snc/platform-unified-accounts/commit/7c4a153d1d7fed342fc55dc9ab26120d4d1a6b7d))
* update health check regions and WAF IP list ([#440](https://github.com/cds-snc/platform-unified-accounts/issues/440)) ([30c8c51](https://github.com/cds-snc/platform-unified-accounts/commit/30c8c515d987b1aa2d4d7ce318fb80a9ac9ca1f3))
* upgrade to FIPS compliant TLS policies ([#439](https://github.com/cds-snc/platform-unified-accounts/issues/439)) ([c6b4a16](https://github.com/cds-snc/platform-unified-accounts/commit/c6b4a1606087e04522d1759e751c54520ed39efa))
* use WAF rule groups for rate limits ([#431](https://github.com/cds-snc/platform-unified-accounts/issues/431)) ([28164a8](https://github.com/cds-snc/platform-unified-accounts/commit/28164a8c66e5db5640d971d6432758ff23ef5fa1))


### Miscellaneous Chores

* **deps:** update all non-major github action dependencies ([#435](https://github.com/cds-snc/platform-unified-accounts/issues/435)) ([ccf1359](https://github.com/cds-snc/platform-unified-accounts/commit/ccf135900f73ac61cb7c260dad1e904ca0084d9f))
* **deps:** update golang:1.27.3-alpine docker digest to fa3d596 ([#434](https://github.com/cds-snc/platform-unified-accounts/issues/434)) ([5cb49cb](https://github.com/cds-snc/platform-unified-accounts/commit/5cb49cbce223ba5631da0024322fd81f2119e702))
* **deps:** update module go.opentelemetry.io/otel/trace to v1.47.0 [security] ([#433](https://github.com/cds-snc/platform-unified-accounts/issues/433)) ([3f6cc4f](https://github.com/cds-snc/platform-unified-accounts/commit/3f6cc4f739342b2d1d736c1eb6b8634912ec09b0))

## [1.6.2](https://github.com/cds-snc/platform-unified-accounts/compare/v1.6.1...v1.6.2) (2026-11-12)


### Bug Fixes

* disable SES IAM user and alarms ([#426](https://github.com/cds-snc/platform-unified-accounts/issues/426)) ([dd623c6](https://github.com/cds-snc/platform-unified-accounts/commit/dd623c681faa473cffcd3af3fdfa20c4897cb0c8))

## [1.6.1](https://github.com/cds-snc/platform-unified-accounts/compare/v1.6.0...v1.6.1) (2026-11-09)


### Bug Fixes

* **deps:** update all minor dependencies ([#423](https://github.com/cds-snc/platform-unified-accounts/issues/423)) ([d6cfad3](https://github.com/cds-snc/platform-unified-accounts/commit/d6cfad3cfd454c99e36b8b03a5e6aa6c44e0aa14))
* **deps:** update all patch dependencies ([#422](https://github.com/cds-snc/platform-unified-accounts/issues/422)) ([d615cba](https://github.com/cds-snc/platform-unified-accounts/commit/d615cbacfe850e309b8de690c21e8257058eda76))


### Miscellaneous Chores

* **deps:** lock file maintenance ([#424](https://github.com/cds-snc/platform-unified-accounts/issues/424)) ([bd7da3e](https://github.com/cds-snc/platform-unified-accounts/commit/bd7da3e9844cfb90c9ec7c9bbd4bea0aed4fe8a4))
* **deps:** update all non-major github action dependencies ([#421](https://github.com/cds-snc/platform-unified-accounts/issues/421)) ([2aec879](https://github.com/cds-snc/platform-unified-accounts/commit/2aec879fb383aedc548279ab5b951463a16ff0d9))

## [1.6.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.5.0...v1.6.0) (2026-11-03)


### Features

* add docker pull OIDC role ([#413](https://github.com/cds-snc/platform-unified-accounts/issues/413)) ([3a20897](https://github.com/cds-snc/platform-unified-accounts/commit/3a20897fe538f95b95133f1c5276c1ec7920804e))
* add ECR pull through cache for public ECR ([#411](https://github.com/cds-snc/platform-unified-accounts/issues/411)) ([12ec116](https://github.com/cds-snc/platform-unified-accounts/commit/12ec11646912e5f7321808f3e927b423d0e770f3))
* add redis instance ([#403](https://github.com/cds-snc/platform-unified-accounts/issues/403)) ([a5d62fc](https://github.com/cds-snc/platform-unified-accounts/commit/a5d62fce5d8e678857260defe41b20ce18b7a5b7))


### Bug Fixes

* add missing id-token permission ([#414](https://github.com/cds-snc/platform-unified-accounts/issues/414)) ([d7cc728](https://github.com/cds-snc/platform-unified-accounts/commit/d7cc728dabfa96d5efb99f7a3b2a03af844536b3))
* adjust database log alert filters ([#420](https://github.com/cds-snc/platform-unified-accounts/issues/420)) ([dca7019](https://github.com/cds-snc/platform-unified-accounts/commit/dca70192e387899483f7af2b3c9587106da1ce62))
* adjust docker-pull OIDC role permission ([#415](https://github.com/cds-snc/platform-unified-accounts/issues/415)) ([1133364](https://github.com/cds-snc/platform-unified-accounts/commit/113336493c61645457ad60e5a8f904bf2a3305f4))
* **deps:** update all patch dependencies ([#395](https://github.com/cds-snc/platform-unified-accounts/issues/395)) ([def9750](https://github.com/cds-snc/platform-unified-accounts/commit/def97509b3037dbeb47570bf8a8b4061b0cf34c8))
* **deps:** update all patch dependencies ([#417](https://github.com/cds-snc/platform-unified-accounts/issues/417)) ([5fc7880](https://github.com/cds-snc/platform-unified-accounts/commit/5fc7880d757fa3dbb386fb3fffb3ee967233a6b9))
* **deps:** update module github.com/aws/aws-sdk-go-v2/service/ssm to v1.81.0 ([#418](https://github.com/cds-snc/platform-unified-accounts/issues/418)) ([9ec3cec](https://github.com/cds-snc/platform-unified-accounts/commit/9ec3cec9a5e25c5c8aeeba7a3780906162712cb4))
* leave space in Slack message for SRE Bot ([#394](https://github.com/cds-snc/platform-unified-accounts/issues/394)) ([5662881](https://github.com/cds-snc/platform-unified-accounts/commit/5662881dd9b7a89eca1c32d9f38a04e7ddfb7ce9))
* PR review deploy IAM permissions ([#412](https://github.com/cds-snc/platform-unified-accounts/issues/412)) ([5c74cd1](https://github.com/cds-snc/platform-unified-accounts/commit/5c74cd11c12a8ef33ccc218f5816be12e6d09b0a))
* prevent PR review env from creating log group ([#399](https://github.com/cds-snc/platform-unified-accounts/issues/399)) ([099027a](https://github.com/cds-snc/platform-unified-accounts/commit/099027a2d812dcccee089f2278fa1bab802ab633))
* revert OIDC sentinel auth ([#410](https://github.com/cds-snc/platform-unified-accounts/issues/410)) ([e5eed37](https://github.com/cds-snc/platform-unified-accounts/commit/e5eed374234f1a4084764391e357ca502ab4a119))
* Sentinel stream name for DNS proxy action ([#405](https://github.com/cds-snc/platform-unified-accounts/issues/405)) ([7b68637](https://github.com/cds-snc/platform-unified-accounts/commit/7b686377b0c2cf45e9f2ac55d5b348d8059982c0))
* switch to Athena managed query results ([#400](https://github.com/cds-snc/platform-unified-accounts/issues/400)) ([25426b6](https://github.com/cds-snc/platform-unified-accounts/commit/25426b6e8313f58db7a63651a6e12b79cc7f7fbb))


### Miscellaneous Chores

* **deps:** lock file maintenance ([#397](https://github.com/cds-snc/platform-unified-accounts/issues/397)) ([5769416](https://github.com/cds-snc/platform-unified-accounts/commit/5769416067cdf8bd353260799d9bc11e2a55b093))
* **deps:** lock file maintenance ([#419](https://github.com/cds-snc/platform-unified-accounts/issues/419)) ([af7e14a](https://github.com/cds-snc/platform-unified-accounts/commit/af7e14a6aeca89621daa806c847b16b525767d59))
* **deps:** update actions/create-github-app-token action to v3 ([#407](https://github.com/cds-snc/platform-unified-accounts/issues/407)) ([5c923ea](https://github.com/cds-snc/platform-unified-accounts/commit/5c923eaaa65a7b48692590d65c9b2d7d450cbf96))
* **deps:** update all non-major github action dependencies ([#396](https://github.com/cds-snc/platform-unified-accounts/issues/396)) ([c9e0aa9](https://github.com/cds-snc/platform-unified-accounts/commit/c9e0aa92a80a5aafedeacce8fa03c8e5327370d9))
* **deps:** update all non-major github action dependencies ([#416](https://github.com/cds-snc/platform-unified-accounts/issues/416)) ([046f6ed](https://github.com/cds-snc/platform-unified-accounts/commit/046f6ed3152ca1473b0e149ef7e3b06ca38957a3))
* **deps:** update googleapis/release-please-action action to v5 ([#408](https://github.com/cds-snc/platform-unified-accounts/issues/408)) ([1ccd455](https://github.com/cds-snc/platform-unified-accounts/commit/1ccd4556b9de1dabd9267088be229e573c7c9086))
* **deps:** update module github.com/go-jose/go-jose/v4 to v4.1.6 [security] ([#401](https://github.com/cds-snc/platform-unified-accounts/issues/401)) ([48683d9](https://github.com/cds-snc/platform-unified-accounts/commit/48683d96c72e110e13c3ece5f295afcf6267995d))
* **deps:** update module golang.org/x/net to v0.62.0 [security] ([#402](https://github.com/cds-snc/platform-unified-accounts/issues/402)) ([3eecba7](https://github.com/cds-snc/platform-unified-accounts/commit/3eecba727650212f6feba996ef94da67b9cf64fb))
* **deps:** update terraform github.com/cds-snc/terraform-modules to v13 ([#409](https://github.com/cds-snc/platform-unified-accounts/issues/409)) ([bdb0892](https://github.com/cds-snc/platform-unified-accounts/commit/bdb0892e8ecd2f05d241a33f96eca0cd5c0d681a))
* revert to Zitadel `start` command ([#392](https://github.com/cds-snc/platform-unified-accounts/issues/392)) ([7c853fb](https://github.com/cds-snc/platform-unified-accounts/commit/7c853fbb7501c7f2b5fa16e4fbe014c6ba849746))
* tighten WAF rate limits for password reset and lockout ([#398](https://github.com/cds-snc/platform-unified-accounts/issues/398)) ([1f96a11](https://github.com/cds-snc/platform-unified-accounts/commit/1f96a11dd9a2a5b01ed429e6aa4c03a64e1ee5ca))
* vpn to elasticache ([#406](https://github.com/cds-snc/platform-unified-accounts/issues/406)) ([6794d87](https://github.com/cds-snc/platform-unified-accounts/commit/6794d87aec705c17179aed31768b29a643d4f4cf))

## [1.5.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.4.5...v1.5.0) (2026-10-22)


### Features

* add new signing secrets ([#389](https://github.com/cds-snc/platform-unified-accounts/issues/389)) ([e95a0ee](https://github.com/cds-snc/platform-unified-accounts/commit/e95a0ee08aca8ac89c1cadfb1f62831cd770b24d))


### Miscellaneous Chores

* upgrade to Zitadel with no eMudhra trust ([#391](https://github.com/cds-snc/platform-unified-accounts/issues/391)) ([b9a1377](https://github.com/cds-snc/platform-unified-accounts/commit/b9a1377e50659aa0ed2c995114415f60e6d66e56))

## [1.4.5](https://github.com/cds-snc/platform-unified-accounts/compare/v1.4.4...v1.4.5) (2026-10-21)


### Miscellaneous Chores

* upgrade to latest Go release ([#386](https://github.com/cds-snc/platform-unified-accounts/issues/386)) ([fea3d7e](https://github.com/cds-snc/platform-unified-accounts/commit/fea3d7eba21fa9036b4e204ee509130c3655b9dd))
* upgrade Zitadel to latest ([#388](https://github.com/cds-snc/platform-unified-accounts/issues/388)) ([e63aa66](https://github.com/cds-snc/platform-unified-accounts/commit/e63aa66666b9e72d06a62225fd2de5a6f334f179))

## [1.4.4](https://github.com/cds-snc/platform-unified-accounts/compare/v1.4.3...v1.4.4) (2026-10-19)


### Bug Fixes

* **deps:** update all patch dependencies ([#383](https://github.com/cds-snc/platform-unified-accounts/issues/383)) ([91e221d](https://github.com/cds-snc/platform-unified-accounts/commit/91e221d9576cfe8b7867beaa9e906bb1c8619142))


### Miscellaneous Chores

* **deps:** lock file maintenance ([#384](https://github.com/cds-snc/platform-unified-accounts/issues/384)) ([a7d5898](https://github.com/cds-snc/platform-unified-accounts/commit/a7d589837d4b2d2b67924e1ea74b125e0d8db082))
* **deps:** update all non-major github action dependencies ([#382](https://github.com/cds-snc/platform-unified-accounts/issues/382)) ([b982f63](https://github.com/cds-snc/platform-unified-accounts/commit/b982f638454a38f7ceb84a654968e2e3ce6b1492))

## [1.4.3](https://github.com/cds-snc/platform-unified-accounts/compare/v1.4.2...v1.4.3) (2026-10-14)


### Bug Fixes

* **deps:** update all minor dependencies ([#378](https://github.com/cds-snc/platform-unified-accounts/issues/378)) ([5a7244b](https://github.com/cds-snc/platform-unified-accounts/commit/5a7244b4bb170a2db8e2f1d1c7e6aecc019fdde0))
* **deps:** update module github.com/zitadel/oidc/v3 to v3.51.11 ([#376](https://github.com/cds-snc/platform-unified-accounts/issues/376)) ([24569b8](https://github.com/cds-snc/platform-unified-accounts/commit/24569b8b829381fb2fc9b303c4dd1bc4ce16c0d5))
* disable public org registration ([#381](https://github.com/cds-snc/platform-unified-accounts/issues/381)) ([13fedaf](https://github.com/cds-snc/platform-unified-accounts/commit/13fedaf8371b2df554d9982f21b795ae21e9d2b3))


### Miscellaneous Chores

* **deps:** lock file maintenance ([#379](https://github.com/cds-snc/platform-unified-accounts/issues/379)) ([fbb622e](https://github.com/cds-snc/platform-unified-accounts/commit/fbb622ed06fb33fe0257c3bbc1d38814a3b080c4))
* **deps:** update all non-major github action dependencies ([#377](https://github.com/cds-snc/platform-unified-accounts/issues/377)) ([3a98a8e](https://github.com/cds-snc/platform-unified-accounts/commit/3a98a8eeda9d24229f5589d075eae06d29267260))

## [1.4.2](https://github.com/cds-snc/platform-unified-accounts/compare/v1.4.1...v1.4.2) (2026-10-09)


### Bug Fixes

* allow per environment anomaly thresholds ([#373](https://github.com/cds-snc/platform-unified-accounts/issues/373)) ([6eb4019](https://github.com/cds-snc/platform-unified-accounts/commit/6eb40195d58d39e7e672ec3dbe7fb9e4bc254c6d))
* allow staging to resolve session.canada.ca ([#374](https://github.com/cds-snc/platform-unified-accounts/issues/374)) ([d6e9720](https://github.com/cds-snc/platform-unified-accounts/commit/d6e9720a167b16066722a86c79680ab2576fbfd4))


### Miscellaneous Chores

* **deps:** update module golang.org/x/net to v0.60.0 [security] ([#375](https://github.com/cds-snc/platform-unified-accounts/issues/375)) ([f2e6db4](https://github.com/cds-snc/platform-unified-accounts/commit/f2e6db42f25fdbf5a0c63e04711b42e745314303))
* disable Freshdesk tickets in Staging ([#371](https://github.com/cds-snc/platform-unified-accounts/issues/371)) ([66bc3de](https://github.com/cds-snc/platform-unified-accounts/commit/66bc3dea350ed7aff9d2ad767c464d0b2928d23d))

## [1.4.1](https://github.com/cds-snc/platform-unified-accounts/compare/v1.4.0...v1.4.1) (2026-10-07)


### Miscellaneous Chores

* change contact us to rate limit ([#369](https://github.com/cds-snc/platform-unified-accounts/issues/369)) ([dd9d67b](https://github.com/cds-snc/platform-unified-accounts/commit/dd9d67bbc805718b51ef4dafdb61086badb9ec81))

## [1.4.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.3.0...v1.4.0) (2026-10-05)


### Features

* add anomaly alerting on user events ([#346](https://github.com/cds-snc/platform-unified-accounts/issues/346)) ([7c15f34](https://github.com/cds-snc/platform-unified-accounts/commit/7c15f34375ff99dab2cb4ca41be98e4a7e284a45))
* add check for non-standard email addresses ([#360](https://github.com/cds-snc/platform-unified-accounts/issues/360)) ([0938dc5](https://github.com/cds-snc/platform-unified-accounts/commit/0938dc56f5bd5faab0b278c599b278f2d9babd48))


### Bug Fixes

* add missing Freshdesk vars ([#364](https://github.com/cds-snc/platform-unified-accounts/issues/364)) ([914b034](https://github.com/cds-snc/platform-unified-accounts/commit/914b0346c134ddab9d4350ce7564ab0013116c91))
* **deps:** update all patch dependencies ([#366](https://github.com/cds-snc/platform-unified-accounts/issues/366)) ([64ce2c0](https://github.com/cds-snc/platform-unified-accounts/commit/64ce2c0eb00fd8c54d727a176e210e63100ec7ac))
* **deps:** update module github.com/zitadel/zitadel-go/v3 to v3.30.0 ([#367](https://github.com/cds-snc/platform-unified-accounts/issues/367)) ([dc657d5](https://github.com/cds-snc/platform-unified-accounts/commit/dc657d55b54db0ed26ee4243d3799a16d94da3a8))


### Miscellaneous Chores

* added freshdesk vars ([#363](https://github.com/cds-snc/platform-unified-accounts/issues/363)) ([e57bd48](https://github.com/cds-snc/platform-unified-accounts/commit/e57bd486fb9b1eb68b479051beb30be0c9047b2c))
* **deps:** lock file maintenance ([#368](https://github.com/cds-snc/platform-unified-accounts/issues/368)) ([6eb70f0](https://github.com/cds-snc/platform-unified-accounts/commit/6eb70f018be144356f0303777942462c111e513c))
* **deps:** update golang:1.27.1-alpine docker digest to 8a5910f ([#365](https://github.com/cds-snc/platform-unified-accounts/issues/365)) ([3cc7865](https://github.com/cds-snc/platform-unified-accounts/commit/3cc7865ca3ac93178ccccb39016b17ec22a4907c))
* remove docker compose and idp-login ([#362](https://github.com/cds-snc/platform-unified-accounts/issues/362)) ([f66a9a9](https://github.com/cds-snc/platform-unified-accounts/commit/f66a9a9eed0720258f15a43f6d309cd512f2cefc))

## [1.3.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.2.0...v1.3.0) (2026-09-28)


### Features

* add integration test after terraform apply ([#349](https://github.com/cds-snc/platform-unified-accounts/issues/349)) ([1ab01d9](https://github.com/cds-snc/platform-unified-accounts/commit/1ab01d9130afbd9977e81479507ee9f184bb74da))


### Bug Fixes

* **deps:** update all minor dependencies ([#355](https://github.com/cds-snc/platform-unified-accounts/issues/355)) ([b19f7de](https://github.com/cds-snc/platform-unified-accounts/commit/b19f7dea3584b1ab291c846b8fc5d3bffcd1ae52))
* **deps:** update all patch dependencies ([#353](https://github.com/cds-snc/platform-unified-accounts/issues/353)) ([03bc577](https://github.com/cds-snc/platform-unified-accounts/commit/03bc577e61454ab78aea863d89c48fdba17049a2))
* integration test repository dispatch ([#352](https://github.com/cds-snc/platform-unified-accounts/issues/352)) ([f52adbe](https://github.com/cds-snc/platform-unified-accounts/commit/f52adbe2be13c801f570b9f08f5ee250442dadad))
* remove permissions from workflow ([#350](https://github.com/cds-snc/platform-unified-accounts/issues/350)) ([14a3394](https://github.com/cds-snc/platform-unified-accounts/commit/14a33941f1f6b8c409d1d2764399433475ced7f6))
* reset portal to using external domain as host header ([#357](https://github.com/cds-snc/platform-unified-accounts/issues/357)) ([7910eca](https://github.com/cds-snc/platform-unified-accounts/commit/7910eca583f279100af82a07c24466ed35f27e0b))
* update login task to use internal URL ([#347](https://github.com/cds-snc/platform-unified-accounts/issues/347)) ([116a636](https://github.com/cds-snc/platform-unified-accounts/commit/116a63622bda01d749e9d1da5d8cca70c69882d6))


### Miscellaneous Chores

* adjust variable definition ([#351](https://github.com/cds-snc/platform-unified-accounts/issues/351)) ([8f01cd1](https://github.com/cds-snc/platform-unified-accounts/commit/8f01cd10afef6bb571b4975f09189208aeb2f323))
* **deps:** lock file maintenance ([#356](https://github.com/cds-snc/platform-unified-accounts/issues/356)) ([7eddde1](https://github.com/cds-snc/platform-unified-accounts/commit/7eddde17da74eb8f058a71c999b8c84557f68674))
* **deps:** update all non-major github action dependencies ([#354](https://github.com/cds-snc/platform-unified-accounts/issues/354)) ([ed645f3](https://github.com/cds-snc/platform-unified-accounts/commit/ed645f30c9bdb12342e66cfc68f11453feeda1f8))
* updated allowed domains to include freshdesk ([#358](https://github.com/cds-snc/platform-unified-accounts/issues/358)) ([07871e3](https://github.com/cds-snc/platform-unified-accounts/commit/07871e337e8b7fee6845e82a719464f86fba50dc))

## [1.2.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.1.1...v1.2.0) (2026-09-24)


### Features

* added waf association to internal idp ([#328](https://github.com/cds-snc/platform-unified-accounts/issues/328)) ([329f7ee](https://github.com/cds-snc/platform-unified-accounts/commit/329f7ee0af9e7ecdf8190e6d173e4003c8acb4af))
* connect contact us form to freshdesk ([#342](https://github.com/cds-snc/platform-unified-accounts/issues/342)) ([ce016e6](https://github.com/cds-snc/platform-unified-accounts/commit/ce016e68fb220b32df16a8c0ecc3b80a85d4256c))


### Bug Fixes

* OIDC role access to new SSM params ([#345](https://github.com/cds-snc/platform-unified-accounts/issues/345)) ([09ed2ce](https://github.com/cds-snc/platform-unified-accounts/commit/09ed2ce049b625a9bae9f4a7aeab79494d3c82ea))

## [1.1.1](https://github.com/cds-snc/platform-unified-accounts/compare/v1.1.0...v1.1.1) (2026-09-24)


### Bug Fixes

* add event retrieval pagination ([#343](https://github.com/cds-snc/platform-unified-accounts/issues/343)) ([762e69a](https://github.com/cds-snc/platform-unified-accounts/commit/762e69a53fe4b9fcd710040e4fbb4eac6e4d5927))
* reduce the service stability polling delay ([#340](https://github.com/cds-snc/platform-unified-accounts/issues/340)) ([2122600](https://github.com/cds-snc/platform-unified-accounts/commit/2122600560604a92cfed403dfed1f77525a486ac))

## [1.1.0](https://github.com/cds-snc/platform-unified-accounts/compare/v1.0.0...v1.1.0) (2026-09-22)


### Features

* add production workflows ([#337](https://github.com/cds-snc/platform-unified-accounts/issues/337)) ([0affa9c](https://github.com/cds-snc/platform-unified-accounts/commit/0affa9c4610a75ee96b5fa84a5c6ca4306554b94))


### Bug Fixes

* remove the hardcoded github runner group ([#339](https://github.com/cds-snc/platform-unified-accounts/issues/339)) ([106f81d](https://github.com/cds-snc/platform-unified-accounts/commit/106f81d3d201266022d8038eca2e10f5b9c5d065))
