---
name: v3-endpoint
description: Use when adding a Cloud Foundry v3 API endpoint to cf-java-client.
---

# Adding a v3 endpoint

## Where things go
- API types: `cloudfoundry-client/src/main/java/org/cloudfoundry/client/v3/<area>/`
  - `_XxxRequest.java`, `_XxxResponse.java` (Immutables), a plain base class for shared fields,
    and the `<Area>V3` interface.
- Reactor implementation: `cloudfoundry-client-reactor/src/main/java/org/cloudfoundry/reactor/client/v3/<area>/`
- A new area also needs an accessor in `CloudFoundryClient` and in `ReactorCloudFoundryClient`.
- Tests: `cloudfoundry-client-reactor/src/test/java/.../v3/<area>/` with JSON fixtures under
  `src/test/resources/fixtures/client/v3/<area>/`.

## Rules
- Copy the patterns of a neighbouring area, including licence header, Javadoc and `checkpoint()`.
- The API reference is offline in `/opt/capi`: `docs/v3/source/includes/resources/<area>/`,
  `app/messages/`, `app/presenters/v3/`, `config/routes.rb`. Take field names from there.
  Never guess a field. If the sources disagree, follow the presenter and note it in your summary.
- List endpoints: request extends `PaginatedRequest` with `@FilterParameter` fields, response
  extends `PaginatedResponse`.
- Only add. Do not remove or rename public types or methods.
- Do not change `cloudfoundry-operations`, `integration-test`, any `pom.xml` or CI files.

## Order of work, per endpoint
1. Write the reactor test and fixtures. The request in the test uses `.method(VERB).path("/...")`.
2. Run it and see it fail: `mvn-offline -q test -pl cloudfoundry-client-reactor -am -Dtest=<Test> -Dsurefire.failIfNoSpecifiedTests=false`
3. Implement. Run the test again.

## Before you finish
Run `check-all`. It must pass. Format problems: `mvn-offline -q spotless:apply`.
Do not commit. Do not run anything against a real Cloud Foundry.
