# Remediations of Security Review Findings

Review date and time: 2026-12-28T17:02:03Z

## Remediations

### Remediation of Finding 1: The photo stays on the phone when it cannot be read

- [x] This remediation implements the security review's recommendation for this finding.
- [ ] This remediation addresses the finding in a way that differs from the security review's recommendation.

Remediation commits:
- [8c5f8b5](https://github.com/tarunmehrda/Incubator-MobileApps/commit/8c5f8b53c8dc771adc60c3e2dcf54fc16e0fb6cd)

Description: The temporary copy is now deleted in a `finally` block, whether the photo could be read or not. A test in `test/app_test.dart` failed before the change.

### Remediation of Finding 2: The photo of an unsaved letter stays when the app is closed

- [x] This remediation implements the security review's recommendation for this finding.
- [ ] This remediation addresses the finding in a way that differs from the security review's recommendation.

Remediation commits:
- [8c5f8b5](https://github.com/tarunmehrda/Incubator-MobileApps/commit/8c5f8b53c8dc771adc60c3e2dcf54fc16e0fb6cd)

Description: When the app starts, it deletes photos that belong to no saved letter, and leftover files in its cache folder. Files that changed within the last hour are kept, because another window of the app may still use them. A photo that Android gives back after the camera was open is also kept. A photo therefore stays until the first start after an hour. Tests are in `test/letter_store_test.dart` and `test/phone_test.dart`.

### Remediation of Finding 3: Letters can be copied to a new phone

- [x] This remediation implements the security review's recommendation for this finding.
- [ ] This remediation addresses the finding in a way that differs from the security review's recommendation.

Remediation commits:
- [7d81c88](https://github.com/tarunmehrda/Incubator-MobileApps/commit/7d81c88ec8a3bd1067793b7fa10ba69c8c82f897)

Description: The rules now exclude all app data from transfers to a new phone. The README says that letters stay on the phone they were scanned with. This was not tried with two phones.

## Non-remediated findings

None.

## Comments

The [test version 0.1.0](https://github.com/tarunmehrda/Incubator-MobileApps/releases/tag/letter-helper-v0.1.0) was built before these changes. They are in version [0.1.1](https://github.com/tarunmehrda/Incubator-MobileApps/releases/tag/letter-helper-v0.1.1).
