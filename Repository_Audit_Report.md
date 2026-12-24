# Repository Audit Report

**Repository audited:** `hamynaeem/flutter-cafe_bite`  
**Local project root:** `E:\Flutter\Github\cafe_bite\cafe_bite`  
**Audit date:** 2026-12-08  
**Audit mode:** Read-only static and GitHub evidence review  

---

## 1. Executive Summary

`cafe_bite` is a small Flutter/Firebase food-ordering application. The implementation includes Firebase Authentication, Google Sign-In, Firestore-backed product/cart/order data, category screens, checkout, profile, order-history, expense-management, and tracking screens. The repository also contains the standard generated platform wrappers for Android, iOS, macOS, Linux, and Windows.

The repository is **public on GitHub now**. It is located at `https://github.com/hamynaeem/flutter-cafe_bite`. There is no `.git` directory in the supplied local project, and no remote configuration is available locally; therefore, local Git-history, first-commit, and authenticity conclusions below come from GitHub's verified commit metadata, not a local clone of the repository.

The project appears **not confirmed to be copied or rebranded**. GitHub searches found a few common asset filenames or generic Flutter food-app patterns in unrelated projects, but no exact source repository, binary asset match, or copied code match was established. The UI and project structure have the appearance of a custom student/app-development project built on standard Flutter/Firebase patterns.

The main completion and readiness risks are:

1. Build dependencies and generated package metadata are not currently resolved in the local environment.
2. `pubspec.yaml` declares assets under `assets/images/Category/`, but that directory is absent.
3. The checkout and order code contains placeholder or unscoped behavior, especially a literal `'user-id'`.
4. Payment flows visibly collect Easypaisa information but do not verify or process real payment transactions.
5. Firestore collections are addressed globally in several screens, but no repository-contained Firestore Rules verify per-user authorization.
6. The only test is the unchanged Flutter counter-test template and does not test the Cafe Bite application.
7. No license is present, creating ownership and redistribution ambiguity.

**Overall assessment:** the project is an identifiable working prototype with substantial feature code, but it is **not build-ready as verified by this read-only audit** and requires dependency restoration, asset/configuration repair, user-scoped data rules, real test coverage, payment integration review, and licensing clarification before production use.

---

## 2. Repository Identity and Visibility

| Item | Verified/Unverified result |
|---|---|
| GitHub owner | `hamynaeem` |
| GitHub repository | [`flutter-cafe_bite`](https://github.com/hamynaeem/flutter-cafe_bite) |
| Current visibility | **Public**; GitHub metadata reports `private: false` |
| Visibility evidence | Repository and commit pages are publicly accessible |
| Visibility history | **Unverified / not recoverable from available evidence** |
| Previously private? | No verified evidence |
| Private-to-public date | **Unknown** |
| Public-to-private date | **Not applicable / no evidence of a private status now** |
| Local Git metadata | No `.git` directory or remote configuration found in the supplied project |
| Repository URL | `https://github.com/hamynaeem/flutter-cafe_bite` |

GitHub does not expose a durable privacy-change timeline through the repository metadata used in this audit. It is therefore not possible to verify whether the repository was previously private or to state an exact visibility-change date. The defensible conclusion is: **it is public as of the audit date; earlier visibility is unknown**.

---

## 3. Git History and Contributor Evidence

GitHub reports exactly one listed commit in the current history response.

| Commit role | Name | Verified GitHub ID | Verified GitHub login | Profile | Commit | Date |
|---|---|---:|---|---|---|---|
| First and latest commit author/committer | `hamynaeem` | `128888550` | `hamzanaeem45` | [GitHub profile](https://github.com/hamzanaeem45) | [Commit 1c2be34e](https://github.com/hamynaeem/flutter-cafe_bite/commit/1c2be34e1b14c9a92c73d3369bbd5984a141999b) | 2025-04-27T07:24:48Z |

The commit Git author name is `hamynaeem` and its GitHub account mapping is `hamzanaeem45`, user ID `128888550`. The commit has message `first commit`.

**First commit:**  
`1c2be34e1b14c9a92c73d3369bbd5984a141999b`

**Latest commit:**  
The same SHA is the only commit returned, and thus is both the first and latest commit in the available public history.

**Commit authenticity:** The author and committer metadata match the same GitHub account mapping. There is no evidence of merge history, signed commits, contributor contributions, or commit rewriting. One commit plus the no-`.git` local state means contributor count beyond this account cannot be verified locally.

**GitHub commit stats:** The commit added 10,989 text LOC as reported by GitHub's commit stats. This is not equivalent to original-authored LOC because it includes platform templates, configuration, assets, and generated or lock data.

---

## 4. Project Purpose and Technology Stack

### Purpose

The application is a campus/cafe-oriented food ordering prototype. It supports browsing food categories, viewing details, cart management, checkout/address entry, multiple payment choices, authentication, profile access, order history, expense management, notifications, and order tracking.

### Stack

| Area | Evidence |
|---|---|
| Application framework | Flutter/Dart |
| State/navigation | GetX for routing/snackbars; `StatefulWidget` and `StreamBuilder` for local state |
| Backend | Firebase Core, Authentication, Cloud Firestore, Firebase Messaging/Storage/Database |
| Google authentication | `google_sign_in` |
| UI assets | Local PNG and TTF assets |
| Android | Gradle/Kotlin |
| iOS/macOS | Swift/Xcode project wrappers |
| Windows/Linux | CMake/C++ runner wrappers |
| Web | HTML/Flutter manifest |
| Package environment | Dart SDK constraint `>=3.2.0 <4.0.0` |

Relevant manifests:

- [pubspec.yaml](/E:/Flutter/Github/cafe_bite/cafe_bite/pubspec.yaml)
- [main.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/main.dart)
- [firebase_options.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/firebase_options.dart)
- [firebase.json](/E:/Flutter/Github/cafe_bite/cafe_bite/firebase.json)

---

## 5. Implemented Features

Verified from source inspection:

| Feature | Evidence |
|---|---|
| App startup and bottom navigation | [main.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/main.dart), [bottom.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/bottom/bottom.dart) |
| Email/password sign-up and login | [siign_up.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/login/siign_up.dart), [login.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/login/login.dart) |
| Google Sign-In | [login.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/login/login.dart) |
| Password reset and OTP screen | [forgot_password.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/login/forgot_password.dart), [otp.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/login/otp.dart) |
| Firestore-backed categories and products | [home_page.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/homepage/home_page.dart) |
| Pizza, burger, sandwich, and rice/biryani category screens | [pizza.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/screens/pizza/pizza.dart), [burger.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/screens/burger/burger.dart), [sandwich.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/screens/sandwich/sandwich.dart), [rice.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/screens/rice/rice.dart) |
| Firestore cart, quantity updates, and subtotal | [carts_creen.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/cart/carts_creen.dart) |
| Address entry and checkout | [check_out.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/checkout/check_out.dart) |
| Cash-on-delivery and Easypaisa selection | [check_out.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/checkout/check_out.dart), [payment_Confirm_Screen.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/PaymentConfirmScreen/payment_Confirm_Screen.dart) |
| Profile and profile editing | [profile.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/profile/profile.dart), [edit_profile.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/profile/edit_profile.dart) |
| Order history | [history.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/history/history.dart) |
| Mock expense/menu management | [expence.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/Expense%20managing/expence.dart) |
| Notifications | [notication.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/Notification/notication.dart) |
| Help center | [help_center.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/helpcenter/help_center.dart) |

No independent production API server or server-side rules are included.

---

## 6. File and LOC Metrics

### Counting method

- **Total files:** recursive file count of the supplied project root, including binary assets and build output. Git metadata is absent locally.
- **Raw LOC:** physical lines of text-like source, configuration, generated, lock, localization/configuration, and template files; binary files are excluded.
- **Excluded LOC:** build output, `.dart_tool`, ephemeral tooling, package/lock metadata, `firebase_options.dart`, and generated plugin registrants.
- **Eligible LOC:** source `.dart` files under `lib/`, excluding generated `firebase_options.dart`.
- **Verified original LOC:** eligible LOC only. It is not a claim of Git-author provenance or legal originality; it means the LOC is not clearly generated or third-party in the supplied snapshot.
- **Other/remainder LOC:** platform templates, configurations, tests, documentation, and platform wrapper code not counted as verified original application LOC.

| Metric | Count |
|---|---:|
| Total files | 274 |
| Raw text LOC | 13,280 |
| Eligible authored source LOC | 5,221 |
| Excluded LOC | 3,633 |
| Other/remainder LOC | 4,426 |
| Verified original LOC | 5,221 |

### Language-wise LOC breakdown

| Language/format | Raw LOC | Eligible LOC | Excluded LOC | Notes |
|---|---:|---:|---:|---|
| Dart | 5,345 | 5,221 | 124 | 124 excluded includes generated `firebase_options.dart`/other generated Dart |
| Kotlin | 5 | 0 | 0 | Flutter/Android template wrapper |
| Java | 89 | 0 | 89 | Generated plugin registration only |
| Swift | 91 | 0 | 91 | Flutter/iOS/macOS template wrappers |
| C/C++ | 625* | 0 | 625 | Desktop runner and generated/plugin code |
| CMake | 56 | 0 | 56 | Flutter/desktop build templates |
| Gradle/build config | 87 | 0 | 87 | Platform configuration |
| Python | 32 | 0 | 32 | Ephemeral/generated tooling helpers |
| HTML | 59 | 0 | 59 | Web template |
| JavaScript/TypeScript | 0 | 0 | 0 | Not implemented |
| PHP | 0 | 0 | 0 | Not implemented |
| JSON/YAML/XML/lock/config | 5,169* | 0 | Mixed | The listed formats include JSON 2,316, lock 1,052, pbxproj 1,309, and other configuration data |

`*` C/C++ raw count combines `.cc` and `.cpp` physical lines. The 5,169 configuration subtotal combines the listed JSON, YAML, XML, lock, plist, xcconfig, pbxproj, and metadata formats; it is not a separate eligible-source or excluded-source classification. The exact verified result is the Dart eligible LOC of 5,221.

**Eligible Dart files:** 34 application/testable files under `lib/`, excluding `firebase_options.dart`. This count excludes the Flutter/Android/generated artifacts and binary assets.

### Excluded LOC categories

| Category | Treatment |
|---|---|
| `build/` | Generated build output |
| `.dart_tool/` | Package/tool generated metadata |
| `ephemeral/` | Generated platform tooling/cache |
| `pubspec.lock` | Dependency lock data |
| `firebase_options.dart` | Generated by FlutterFire CLI |
| Generated plugin registrants | Generated third-party integration code |
| Android/iOS/macOS/Linux/Windows templates | Copied/default Flutter platform scaffolding |
| Assets, fonts, icons | Non-source binary data |

---

## 7. Git Authenticity and Ownership

The public repository is owned by the GitHub account [`hamynaeem`](https://github.com/hamynaeem), while the commit author mapping resolves to [`hamzanaeem45`](https://github.com/hamzanaeem45). The account mapping and commit metadata are internally consistent, but a name does not legally establish authorship or ownership.

No `LICENSE`, `COPYING`, or copyright notice was found. This is a licensing and ownership risk, not evidence that the code was licensed from a third party.

No signed commits or provenance attestations are present in the available evidence.

---

## 8. Copied, Reskinned, Rebranded, or Template Assessment

### Confirmed matches

**No exact source match was confirmed.**

There is no verified evidence that the whole repository was copied or forked from another GitHub project or marketplace template. GitHub search returned no repository marked as a fork of another project and no exact match for the Firebase project ID or unique `OrderCountdownScreen` outside this repository.

### Possible similarities

- [`himaloy007/FoodiApp`](https://github.com/himaloy007/FoodiApp) contains a code reference to `pizzza.png` and a similar food-category concept. This establishes only a shared generic filename, not a confirmed asset or source copy.
- [`OscarNii/Flutter-PizzaApp-`](https://github.com/OscarNii/Flutter-PizzaApp-) contains an asset filename `pizzza.png`, but no confirmed matching binary or source structure.
- [`TauseefAlpha/restruantweb`](https://github.com/TauseefAlpha/restruantweb) contains `baryani.png`, but it is a web project and no source or asset identity match was verified.
- [`pravishsingh/react-cafe-website`](https://github.com/pravishsingh/react-cafe-website) uses `pizzza.png` in a separate React project. It is a weak filename similarity only.
- [`harshitha010107-ai/cafe-bite`](https://github.com/harshitha010107-ai/cafe-bite) is a different Dart project in a similarly named repository. The available file list and naming did not show exact unique class/code matches with this project.

### Template indicators

- Standard Flutter platform scaffolding is present in Android, iOS, macOS, Linux, and Windows.
- The Android `MainActivity.kt`, launcher resources, manifests, Gradle scaffolding, and desktop runner wrappers are standard/generated templates.
- [widget_test.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/test/widget_test.dart) is the unchanged Flutter counter-test template.
- README text is also the default Flutter starter README.
- `firebase_options.dart` is explicitly marked generated by FlutterFire CLI.

### Assets

The repository contains branding-style images, app icons, food images, payment logos, and fonts. No asset licensing metadata, source attribution, or provenance manifest is present. In particular, Google, PayPal, and Mastercard-style logos should not be assumed redistributable or authorized for commercial use. The project has no license for the assets or code.

### Overall originality conclusion

**Assessment: likely original/prototype application with standard template and generic asset reuse; exact copying from another GitHub, commercial app, or marketplace template is not confirmed.**

This is a source-and-name comparison, not a binary asset hash audit or a legal originality determination.

---

## 9. AI-Generated Code Indicators

Potential indicators, which are not proof of AI generation:

- Repeated explanatory inline comments such as `// Ensure this path is correct`, `// Updated color`, and `// corrected parameter name`.
- Polished comments introduced inconsistently across otherwise inconsistent code.
- Identical card/list construction patterns repeated across screens.
- Large mixed-quality sections with both complete feature code and placeholder comments.
- Default Flutter/FlutterFire comments and generated markers.
- Test file remains an untouched counter example.
- English copy and names appear consistent with basic AI-assisted or tutorial-assisted development, but there is no reliable attribution evidence.

The GitHub commit is a single commit with no local authorship history to evaluate AI patterns beyond source evidence.

---

## 10. Placeholder Features and Incomplete Areas

### Confirmed placeholders

| Area | Evidence |
|---|---|
| Counter widget test | [widget_test.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/test/widget_test.dart) expects `0` and `1`, not Cafe Bite behavior |
| Mock expense menu | [expence.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/Expense%20managing/expence.dart) explicitly defines a static/mock product list |
| Hardcoded order user ID | [check_out.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/checkout/check_out.dart) assigns `String userId = 'user-id'` |
| Easypaisa "processing" | [payment_Confirm_Screen.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/PaymentConfirmScreen/payment_Confirm_Screen.dart) only displays a snackbar |
| Home search control | [home_page.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/homepage/home_page.dart) search action is commented out/has no implementation |
| Order history field mismatch | [history.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/history/history.dart) looks for `productName`, `flavor`, `createdAt`, but checkout creates `cartItems`, `timestamp`, and `status` |
| Custom DateFormat stub | [history.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/history/history.dart) includes a local `DateFormat(String s) {}` declaration instead of the imported/functional `intl` formatter |

### Likely incomplete areas

- OTP UI exists, but the implementation requires verification against actual provider behavior.
- Firebase Storage, Messaging, and Database dependencies are declared, but their main feature usage is not established from this snapshot.
- The web configuration throws unsupported for web and the Android-only Firebase config is incomplete for iOS/macOS/Windows/Linux.

---

## 11. Security Vulnerabilities and Risks

The following are static risks; server-side exploitability was not verified because no Firestore Rules or backend is supplied and application code was not executed.

### High

1. **Checkout uses a placeholder and shared-address pattern**
   - [check_out.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/checkout/check_out.dart) writes `userId: 'user-id'`.
   - Address data is read/written at fixed document `addresses/user-address`.
   - This may overwrite one shared address across users or fail to associate orders with a real account.

2. **No repository-contained Firestore authorization rules**
   - [firebase.json](/E:/Flutter/Github/cafe_bite/cafe_bite/firebase.json) contains Flutter/Firebase configuration only.
   - [cart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/cart/carts_creen.dart), [checkout](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/checkout/check_out.dart), and [history](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/history/history.dart) access global collections.
   - Without verified rules, cross-user read/write or order manipulation may be possible.

3. **Personal/payment data is collected without a processing or protection design**
   - Phone numbers and Easypaisa account numbers are persisted or submitted.
   - No encryption layer or explicit server-side validation is present.

### Medium

1. **Firebase API configuration is public in source**
   - The FlutterFire-generated file contains a Firebase API key and project identifiers.
   - Firebase web/API keys are generally client identifiers, not server secrets, but unrestricted backend rules or unrestricted APIs can still expose data or resources.

2. **Payment confirmation is simulation-only**
   - Easypaisa/COD screens do not establish a verified payment callback or gateway transaction.

3. **Error details are displayed directly to users**
   - [cart](/E:/Flutter/Github/cafe_bite/cafe_bite/lib/pages/cart/carts_creen.dart) includes `Text('An error occurred: ${snapshot.error}')`, which can expose implementation details.

4. **Potentially insecure/unsafe debug release configuration**
   - [app/build.gradle](/E:/Flutter/Github/cafe_bite/cafe_bite/android/app/build.gradle) uses signing of the debug key for release builds.

### Low

1. App prints or logs errors in several files.
2. Broad exception handling shows raw errors or generic snackbars.
3. Password minimum is 6 characters, which follows Firebase defaults but is weak for some modern production policies.

---

## 12. Code Quality

### Positive findings

- Features are organized into meaningful directories for login, cart, checkout, profile, products, and category screens.
- Firebase Auth and Firestore usage is consistent enough for a prototype.
- Loading, empty, and error states are present in several Firestore screens.
- Asset declarations and navigation structure are clear.

### Quality risks

- Typographical filenames and mismatched class/screen names (`carts_creen.dart`, `siign_up.dart`, `notication.dart`, `expence.dart`) hinder navigation and maintenance.
- Some duplicate/overlapping implementations exist for product details and checkout/payment screens.
- Static diagnostics report unresolved package imports and missing APIs in the environment. The workspace had 196 reported Dart problems when inspected; this also reflects dependencies not being resolved/restored in the local `.dart_tool` state.
- The test suite is template-only and will not validate actual app behavior.
- Several comments describe fixes or additions, indicating iterative patching rather than a stable architecture.
- No explicit repository-level service/rule abstractions centralize Firestore data access.
- Inconsistent null handling and data-schema assumptions can produce runtime mismatches.

---

## 13. Build Readiness

**Status: Not verified ready for release/build.**

### Verified build blockers or probable blockers

| Issue | Evidence |
|---|---|
| Missing declared asset directory | `pubspec.yaml` declares `assets/images/Category/`, which is absent |
| Package resolution not available | Static diagnostics report unresolved package URIs for GetX, Firebase, and Flutter packages |
| Stale `.dart_tool` state | `.dart_tool/package_config.json` references local package paths and is generated/cache data |
| Android Firebase config possibly absent | `firebase.json` references `android/app/google-services.json`, but the supplied snapshot does not contain it |
| Web/iOS/macOS/Linux Firebase configurations incomplete | `firebase_options.dart` throws unsupported configuration for non-Android platforms |
| Debug signing used for release | [app/build.gradle](/E:/Flutter/Github/cafe_bite/cafe_bite/android/app/build.gradle) |
| Android release TODO | Signing config remains a TODO in the Gradle file |
| Only template test | [widget_test.dart](/E:/Flutter/Github/cafe_bite/cafe_bite/test/widget_test.dart) |

No application build or test command was executed, per the read-only requirement. The diagnosis is based on static manifests, source, generated metadata, assets, and diagnostics.

---

## 14. Licensing Risks

- No license file is included.
- The project description, package manifest, and README are default Flutter text and do not establish licensing terms.
- Local asset folders contain payment-provider and food images but no attribution or source metadata.
- Third-party packages are governed by their own licenses, but no package-license report or policy is included.
- Logo and brand usage may require trademark or service permissions even if an image is freely downloaded.
- The repository may be reused by others, but the absence of a license means rights are not clearly granted.

---

## 15. Dependency and Generated Code Scope

Third-party dependencies declared in `pubspec.yaml` include Firebase, GetX, Pinput, Google Sign-In, Provider, cached network images, phone caller, URL launcher, image picker, launcher icons, and Cloud Firestore/Storage/Database packages. Exact dependency source and license audit was not performed because executing package resolution or exposing package-cache content was outside the read-only scope.

The `pubspec.lock` is dependency data and excluded from verified original LOC.

---

## 16. Final Recommendation

**Do not promote this repository as production-ready or commercially distributable in its current state.**

Recommended actions before release:

1. Restore and verify dependencies with a normal Flutter environment, then rerun static analysis and build commands.
2. Add the missing `assets/images/Category/` asset directory or remove its manifest entry.
3. Add the required Android `google-services.json` and complete Firebase configuration for every supported platform.
4. Replace Firebase placeholder data with authenticated, user-scoped Firestore documents.
5. Define and test Firestore Security Rules for `users`, `cart`, `orders`, `addresses`, and `products`.
6. Replace the literal order user ID with `FirebaseAuth.instance.currentUser?.uid`.
7. Integrate a real payment provider or clearly label payment methods as demo-only.
8. Replace the counter test with tests for login, cart, checkout, profile, and order history.
9. Remove/implement placeholder search and mock expense data.
10. Remove or repair the local `DateFormat` declaration and order-history data-schema mismatch.
11. Add a copyright/license notice and provenance/attribution for assets and third-party code.
12. Replace debug release signing and add release signing only through protected credentials.
13. Correct misspelled filenames and centralize inconsistent product/order schemas.

---

## 17. Evidence Classification

### Verified facts

- Public GitHub repository exists and is public now.
- Public commit SHA, author name, GitHub account mapping, profile URL, commit date, and commit message.
- Local file inventory and LOC totals based on the supplied filesystem.
- Key source features and placeholder/test code found in named files.
- No license file found.
- No local `.git` metadata or remote found.
- No exact source copy or fork relationship established.
- Static diagnostics and missing asset/build configuration observed.

### Assumptions

- A GitHub search result for shared asset filenames represents generic reuse or weak similarity, not confirmed copying.
- AI-generation indicators are stylistic clues, not proof.
- Firestore rules may exist outside the repository or at the production console, but that is not verified here.
- The public repository history may have had force pushes or branches not visible in the local snapshot; that cannot be verified locally.

### Unverified

- Exact visibility history and any private-to-public date.
- Actual commit signing/authorship beyond GitHub metadata.
- Whether assets were legally licensed or purchased.
- Whether backend payment or Firestore settings are protected outside the repository.
- Whether a full build succeeds after dependency restoration.
- Whether deleted branches or commits once existed.
