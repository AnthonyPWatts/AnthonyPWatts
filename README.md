# Anthony Watts

I’m a senior C#/.NET architect building reusable libraries and developer tools. My side projects range from machine learning to a turn-based strategy game.

[Portfolio & engineering notes](https://anthonypwatts.co.uk/)

## [ISOCodex](https://anthonypwatts.co.uk/projects/isocodex/)

I publish .NET libraries for postal addresses, country codes and money. The library source is private. The docs and runnable examples are public.

**NuGet** shows the stable release and [target frameworks](https://github.com/AnthonyPWatts/ISOCodex.Addressing.Docs/blob/main/docs/compatibility.md) found by the latest weekly check. **Pinned** is the version used by each example.

| Library | NuGet version & targets | Pinned | Sample CI | Audit | GitHub example |
| --- | :---: | :---: | :---: | :---: | --- |
| [Addressing](https://github.com/AnthonyPWatts/ISOCodex.Addressing.Docs) | <!-- Addressing -->[![v2.2.0 · .NET Standard 2.0](https://img.shields.io/badge/v2.2.0-.NET%20Standard%202.0-512BD4?logo=nuget&logoColor=white&labelColor=005a9e)](https://www.nuget.org/packages/ISOCodex.Addressing/2.2.0#supportedframeworks-body-tab)<!-- /Addressing --> | [![Addressing version used by the example][addressing-pin]](https://github.com/AnthonyPWatts/ISOCodex.Addressing.Docs/blob/main/samples/DynamicAddressFormDemo/DynamicAddressFormDemo.csproj) | [![Addressing example checks][addressing-ci]][addressing-ci-runs] | [![Addressing dependency audit][addressing-audit]][addressing-audit-runs] | [Address form](https://github.com/AnthonyPWatts/ISOCodex.Addressing.Docs/tree/main/samples/DynamicAddressFormDemo) |
| [Countries](https://github.com/AnthonyPWatts/ISOCodex.Countries.Docs) | <!-- Countries -->[![v1.1.2 · .NET 8.0, .NET Standard 2.0](https://img.shields.io/badge/v1.1.2-.NET%208.0%2C%20.NET%20Standard%202.0-512BD4?logo=nuget&logoColor=white&labelColor=005a9e)](https://www.nuget.org/packages/ISOCodex.Countries/1.1.2#supportedframeworks-body-tab)<!-- /Countries --> | [![Countries version used by the example][countries-pin]](https://github.com/AnthonyPWatts/ISOCodex.Countries.Docs/blob/main/samples/CountryLookup.Console/CountryLookup.Console.csproj) | [![Countries example checks][countries-ci]][countries-ci-runs] | [![Countries dependency audit][countries-audit]][countries-audit-runs] | [Country lookup](https://github.com/AnthonyPWatts/ISOCodex.Countries.Docs/tree/main/samples/CountryLookup.Console) |
| [Currency](https://github.com/AnthonyPWatts/ISOCodex.Currency.Docs) | <!-- Currency -->[![v1.1.2 · .NET Standard 2.0](https://img.shields.io/badge/v1.1.2-.NET%20Standard%202.0-512BD4?logo=nuget&logoColor=white&labelColor=005a9e)](https://www.nuget.org/packages/ISOCodex.Currency/1.1.2#supportedframeworks-body-tab)<!-- /Currency --> | [![Currency version used by the example][currency-pin]](https://github.com/AnthonyPWatts/ISOCodex.Currency.Docs/blob/main/samples/CheckoutPricingApi/CheckoutPricingApi.csproj) | [![Currency example checks][currency-ci]][currency-ci-runs] | [![Currency dependency audit][currency-audit]][currency-audit-runs] | [Checkout API](https://github.com/AnthonyPWatts/ISOCodex.Currency.Docs/tree/main/samples/CheckoutPricingApi) |

The example projects specify .NET SDK <!-- sdks -->10.0.405<!-- /sdks -->. The checks on `main` run the examples and audit their dependencies.

## [SQLParcel](https://github.com/AnthonyPWatts/SQLParcel)

Build disposable databases from a folder of SQL scripts. Run several copies side by side and reset one without disturbing the others.

Use **Docker with Linux containers**. The standalone CLI bundles .NET. You can also [build MySQL <!-- mysql -->8.4<!-- /mysql --> locally](https://github.com/AnthonyPWatts/SQLParcel/tree/main/providers/mysql).

| Check on `main` | Status | Try it |
| --- | :---: | --- |
| Docker build & smoke tests | [![Docker build and smoke tests][docker-ci]][docker-ci-runs] | Pull a [SQL Server <!-- sqlserver -->2022<!-- /sqlserver -->](https://github.com/AnthonyPWatts/SQLParcel/pkgs/container/sqlparcel%2Fdatabase-container) or [PostgreSQL <!-- postgres -->16<!-- /postgres -->](https://github.com/AnthonyPWatts/SQLParcel/pkgs/container/sqlparcel%2Fdatabase-container-postgres) image |
| CLI builds & tests | [![CLI builds and tests][cli-ci]][cli-ci-runs] | [Download a preview](https://github.com/AnthonyPWatts/SQLParcel#get-the-executable) · [Run your first database](https://github.com/AnthonyPWatts/SQLParcel/blob/main/docs/cli-quick-start.md) |

[![CLI target framework][cli-target]](https://github.com/AnthonyPWatts/SQLParcel/blob/main/cli/SqlParcel.csproj) · [Build from source](https://github.com/AnthonyPWatts/SQLParcel#build-from-source) · [SQL Docker Deploy Kit origins](https://anthonypwatts.co.uk/projects/sql-deploy-kit/)

## [DeSpoilerize](https://github.com/AnthonyPWatts/Despoilerize)

Choose the sports and shows you’re catching up on. DeSpoilerize [checks pages locally](https://github.com/AnthonyPWatts/Despoilerize#privacy-stance) to hide likely spoilers in Chrome and Edge. Install it from the Chrome Web Store for automatic updates.

| Chrome Web Store | GitHub release | Source on `main` |
| :---: | :---: | :---: |
| [![Chrome Web Store version][store]](https://chromewebstore.google.com/detail/despoilerize/ekckhdeeoilbnocmcpnhbcocbapjpmof) | [![GitHub release version][release]](https://github.com/AnthonyPWatts/Despoilerize/releases/latest) | [![Source package version][source]](https://github.com/AnthonyPWatts/Despoilerize/blob/main/package.json) |

[![Manifest version on main][manifest]](https://github.com/AnthonyPWatts/Despoilerize/blob/main/manifest.json) · [Built with TypeScript <!-- typescript -->5.9.3<!-- /typescript --> and Vite <!-- vite -->8.0.16<!-- /vite -->](https://github.com/AnthonyPWatts/Despoilerize/blob/main/package-lock.json)

[See it in action](https://github.com/AnthonyPWatts/Despoilerize#see-it-in-use) · [How spoiler detection works](https://anthonypwatts.co.uk/projects/despoilerize/#detection)

## [Pump It Up](https://github.com/AnthonyPWatts/imperial-capstone/tree/main/stage-1-pump-it-up)

I trained models to predict which waterpoints in Tanzania work, need repairs or have stopped working. My CatBoost ensemble scored **0.8304** and [topped the public leaderboard on 5 September 2026](https://anthonypwatts.co.uk/projects/pump-it-up/#results).

[Tested environment](https://github.com/AnthonyPWatts/imperial-capstone#local-setup) · [Python <!-- python -->3.14.5<!-- /python --> and CatBoost <!-- catboost -->1.2.10<!-- /catboost -->](https://github.com/AnthonyPWatts/imperial-capstone/blob/main/requirements.txt). The dashboard runs in your browser.

[Explore the dashboard](https://anthonypwatts.github.io/imperial-capstone/stage-1-pump-it-up/dashboard/) · [Read the experiment reports](https://github.com/AnthonyPWatts/imperial-capstone/tree/main/stage-1-pump-it-up/reports) · [Why some local gains didn’t carry over](https://anthonypwatts.co.uk/projects/pump-it-up/#generalisation)

## [Cycles](https://anthonypwatts.co.uk/projects/cycles/)

In this browser strategy game, a civilisation’s history survives the end of its galaxy. The simulation [resolves each turn](https://anthonypwatts.co.uk/projects/cycles/#simulation) in a fixed order, so submitting orders first gives no advantage.

[![Technologies in the public project notes][cycles-stack]](https://anthonypwatts.co.uk/projects/cycles/)

[View screenshots](https://anthonypwatts.co.uk/projects/cycles/#media) · [How history survives across cycles](https://anthonypwatts.co.uk/projects/cycles/#history)

---

[Maths and machine learning notebooks](https://github.com/AnthonyPWatts/imperial-ai-coursework/tree/main/maths-refresh)

[addressing-pin]: https://img.shields.io/badge/dynamic/xml?url=https%3A%2F%2Fraw.githubusercontent.com%2FAnthonyPWatts%2FISOCodex.Addressing.Docs%2Fmain%2Fsamples%2FDynamicAddressFormDemo%2FDynamicAddressFormDemo.csproj&query=%2FProject%2FItemGroup%2FPackageReference%5B%40Include%3D%22ISOCodex.Addressing%22%5D%2F%40Version&label=&prefix=v&color=52616f&logo=github&logoColor=white&style=for-the-badge
[addressing-ci]: https://img.shields.io/github/actions/workflow/status/AnthonyPWatts/ISOCodex.Addressing.Docs/samples.yml?branch=main&label=&style=for-the-badge
[addressing-ci-runs]: https://github.com/AnthonyPWatts/ISOCodex.Addressing.Docs/actions/workflows/samples.yml?query=branch%3Amain
[addressing-audit]: https://img.shields.io/github/actions/workflow/status/AnthonyPWatts/ISOCodex.Addressing.Docs/dependency-audit.yml?branch=main&label=&style=for-the-badge
[addressing-audit-runs]: https://github.com/AnthonyPWatts/ISOCodex.Addressing.Docs/actions/workflows/dependency-audit.yml?query=branch%3Amain

[countries-pin]: https://img.shields.io/badge/dynamic/xml?url=https%3A%2F%2Fraw.githubusercontent.com%2FAnthonyPWatts%2FISOCodex.Countries.Docs%2Fmain%2Fsamples%2FCountryLookup.Console%2FCountryLookup.Console.csproj&query=%2FProject%2FItemGroup%2FPackageReference%5B%40Include%3D%22ISOCodex.Countries%22%5D%2F%40Version&label=&prefix=v&color=52616f&logo=github&logoColor=white&style=for-the-badge
[countries-ci]: https://img.shields.io/github/actions/workflow/status/AnthonyPWatts/ISOCodex.Countries.Docs/samples.yml?branch=main&label=&style=for-the-badge
[countries-ci-runs]: https://github.com/AnthonyPWatts/ISOCodex.Countries.Docs/actions/workflows/samples.yml?query=branch%3Amain
[countries-audit]: https://img.shields.io/github/actions/workflow/status/AnthonyPWatts/ISOCodex.Countries.Docs/dependency-audit.yml?branch=main&label=&style=for-the-badge
[countries-audit-runs]: https://github.com/AnthonyPWatts/ISOCodex.Countries.Docs/actions/workflows/dependency-audit.yml?query=branch%3Amain

[currency-pin]: https://img.shields.io/badge/dynamic/xml?url=https%3A%2F%2Fraw.githubusercontent.com%2FAnthonyPWatts%2FISOCodex.Currency.Docs%2Fmain%2Fsamples%2FCheckoutPricingApi%2FCheckoutPricingApi.csproj&query=%2FProject%2FItemGroup%2FPackageReference%5B%40Include%3D%22ISOCodex.Currency%22%5D%2F%40Version&label=&prefix=v&color=52616f&logo=github&logoColor=white&style=for-the-badge
[currency-ci]: https://img.shields.io/github/actions/workflow/status/AnthonyPWatts/ISOCodex.Currency.Docs/samples.yml?branch=main&label=&style=for-the-badge
[currency-ci-runs]: https://github.com/AnthonyPWatts/ISOCodex.Currency.Docs/actions/workflows/samples.yml?query=branch%3Amain
[currency-audit]: https://img.shields.io/github/actions/workflow/status/AnthonyPWatts/ISOCodex.Currency.Docs/dependency-audit.yml?branch=main&label=&style=for-the-badge
[currency-audit-runs]: https://github.com/AnthonyPWatts/ISOCodex.Currency.Docs/actions/workflows/dependency-audit.yml?query=branch%3Amain

[docker-ci]: https://img.shields.io/github/actions/workflow/status/AnthonyPWatts/SQLParcel/docker_ci_cd.yml?branch=main&label=&style=for-the-badge
[docker-ci-runs]: https://github.com/AnthonyPWatts/SQLParcel/actions/workflows/docker_ci_cd.yml?query=branch%3Amain
[cli-ci]: https://img.shields.io/github/actions/workflow/status/AnthonyPWatts/SQLParcel/executables.yml?branch=main&label=&style=for-the-badge
[cli-ci-runs]: https://github.com/AnthonyPWatts/SQLParcel/actions/workflows/executables.yml?query=branch%3Amain

[store]: https://img.shields.io/chrome-web-store/v/ekckhdeeoilbnocmcpnhbcocbapjpmof?label=&style=for-the-badge&logo=googlechrome&logoColor=white&color=126b47
[release]: https://img.shields.io/github/v/release/AnthonyPWatts/Despoilerize?label=&style=for-the-badge&logo=github&logoColor=white&color=52616f
[source]: https://img.shields.io/github/package-json/v/AnthonyPWatts/Despoilerize/main?label=&style=for-the-badge&logo=github&logoColor=white&color=52616f

[cli-target]: https://img.shields.io/badge/dynamic/xml?url=https%3A%2F%2Fraw.githubusercontent.com%2FAnthonyPWatts%2FSQLParcel%2Fmain%2Fcli%2FSqlParcel.csproj&query=%2FProject%2FPropertyGroup%2FTargetFramework&label=CLI%20target&color=512BD4
[manifest]: https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2FAnthonyPWatts%2FDespoilerize%2Fmain%2Fmanifest.json&query=%24.manifest_version&label=Manifest%20on%20main&color=3256a4
[cycles-stack]: https://img.shields.io/badge/dynamic/xml?url=https%3A%2F%2Fanthonypwatts.co.uk%2Fprojects%2Fcycles%2F&query=%2F%2Ful%5B%40aria-label%3D%22Project%20technologies%22%5D%2Fli%2Ftext()&label=Built%20with&color=512BD4
