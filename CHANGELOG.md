# Changelog

## [0.2.1](https://github.com/UnstoppableMango/CliWrap.FSharp/compare/v0.2.0...v0.2.1) (2026-12-25)


### Bug Fixes

* **deps:** update cliwrap ([#307](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/307)) ([55b7bc7](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/55b7bc7f047c133d75574a4a6459d7e9fb1692d2))

## [0.2.0](https://github.com/UnstoppableMango/CliWrap.FSharp/compare/v0.1.0...v0.2.0) (2026-11-22)


### ⚠ BREAKING CHANGES

* a lone target in `pipeline { }` used to capture stderr and now captures stdout.

### Bug Fixes

* keep every stage of a pipeline chain and send a lone target stdout ([#295](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/295)) ([16cf138](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/16cf1382de4eca35e0bf5ded8433268a925d7057))
* reference FSharp.Core explicitly so locked restores survive SDK roll-forward ([#297](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/297)) ([f10fef3](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/f10fef3acbf18aaa7ed5a6aeec319b9c900077ca)), closes [#248](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/248)

## [0.1.0](https://github.com/UnstoppableMango/CliWrap.FSharp/compare/v0.0.12...v0.1.0) (2026-11-22)


### Features

* add observe and listen event streams ([#285](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/285)) ([b8de220](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/b8de2201a1127a54b734efca5dcb1e94171bc2c0))
* reach CliWrap 3.10.5 parity in the Cli module, fix execf token order ([#286](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/286)) ([194f527](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/194f5278d3f2a67f0af00cb698ec1ee1b42a974a))


### Bug Fixes

* housekeeping ([#249](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/249)) ([5f48103](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/5f481038cd9231de6c2ba3beb893f6e0d0440795))
* **nix:** build with .NET SDK 11 and refresh NuGet deps ([#279](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/279)) ([e70ef04](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/e70ef04bdd6c6cc862888c1a7adc7d9841eabac2))


### Documentation

* add agent skills configuration ([#278](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/278)) ([bb276bd](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/bb276bdd6473438971faef1578e21095baadcaa5))
* add Hercules CI badge ([#257](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/257)) ([6e03cf3](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/6e03cf37637d76abfbbaf45bf62ffdf6ccd1de7f))
* add OpenSSF Best Practices badge ([#294](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/294)) ([3d04d6f](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/3d04d6f6f73ec79fe9d7948535f8eb26be9e3ba4))
* add SECURITY.md and CONTRIBUTING.md for OpenSSF Best Practices ([#287](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/287)) ([57b6fbb](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/57b6fbbbe6e47ca53fc5f961a0abfdf4cb4f4849))
* point build badge at ci.yml workflow ([#293](https://github.com/UnstoppableMango/CliWrap.FSharp/issues/293)) ([e79e849](https://github.com/UnstoppableMango/CliWrap.FSharp/commit/e79e849f5f99d5b9e968a76cd91136990889d1c9))
