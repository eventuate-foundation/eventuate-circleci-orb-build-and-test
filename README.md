# Orb Template


[![CircleCI Build Status](https://circleci.com/gh/eventuate-foundation/eventuate-circleci-orb-build-and-test.svg?style=shield "CircleCI Build Status")](https://circleci.com/gh/eventuate-foundation/eventuate-circleci-orb-build-and-test) [![CircleCI Orb Version](https://badges.circleci.com/orbs/eventuate_io/eventuate-gradle-build-and-test.svg)](https://circleci.com/orbs/registry/orb/eventuate_io/eventuate-gradle-build-and-test) [![GitHub License](https://img.shields.io/badge/license-MIT-lightgrey.svg)](https://raw.githubusercontent.com/eventuate-foundation/eventuate-circleci-orb-build-and-test/master/LICENSE) [![CircleCI Community](https://img.shields.io/badge/community-CircleCI%20Discuss-343434.svg)](https://discuss.circleci.com/c/ecosystem/orbs)



The `eventuate_io/eventuate-gradle-build-and-test` orb's `build-and-test` job installs Java, runs a project's build-and-test script on a machine executor, and saves its test results and container logs.

## Caching

The job restores and saves two CircleCI caches:

* **The dependency cache**: `~/.gradle/caches/modules-2`, `~/.gradle/caches/journal-1`, `~/.gradle/wrapper` and `~/.m2/repository`. Its key is the checksum of `checksum_files` and the current ISO week, so each week's first job saves a new cache, which starts from the previous one. It is saved after the build, even when the build fails. Set `cache: false` to use no cache.
* **The Gradle build cache**, only with `gradle_build_cache: true`: `~/.gradle/caches/build-cache-1`, keyed by the job name, the branch and the revision, and Gradle's build cache is enabled for every build. Use it only when every test task declares what its result depends on, such as its environment and the container images it tests against.

To run builds with fresh dependencies, without changing the project's configuration, set the project's `REFRESH_DEPENDENCIES` environment variable to `true`, for example with `circleci envvar set REFRESH_DEPENDENCIES true --project gh/<org>/<repo>`, and rerun the workflow. Each job then deletes the restored dependency cache before the build, so every dependency is downloaded again. Delete the variable afterwards, with `circleci envvar delete REFRESH_DEPENDENCIES --project gh/<org>/<repo>`, or every build keeps downloading every dependency.

The `restore-gradle-cache`, `save-gradle-cache` and `save-test-results` commands let a project that defines its own job use the same steps.

`save-test-results` copies each `build/test-results/**/*.xml` file to `~/junit`, keeping its path, so files with the same name from different subprojects or test tasks don't overwrite each other.

---

## Resources

[CircleCI Orb Registry Page](https://circleci.com/orbs/registry/orb/eventuate_io/eventuate-gradle-build-and-test) - The official registry page of this orb for all versions, executors, commands, and jobs described.

[CircleCI Orb Docs](https://circleci.com/docs/2.0/orb-intro/#section=configuration) - Docs for using, creating, and publishing CircleCI Orbs.

### How to Contribute

We welcome [issues](https://github.com/eventuate-foundation/eventuate-circleci-orb-build-and-test/issues) to and [pull requests](https://github.com/eventuate-foundation/eventuate-circleci-orb-build-and-test/pulls) against this repository!

### How to Publish An Update
1. Push the changes to the `main` branch, and wait for its CircleCI pipeline to pass. It publishes a development version of the orb, `dev:<commit sha>`, and runs the test jobs in `.circleci/test-deploy.yml` against it.
2. Find the current version of the orb:
    ```bash
    circleci orb get eventuate_io/eventuate-gradle-build-and-test | grep "Latest Version"
    ```
3. Create a GitHub release with the next [semantic version](http://semver.org/) tag, such as `v0.2.13`, and release notes generated from the commits since the previous release:
    ```bash
    gh release create v0.2.13 --repo eventuate-foundation/eventuate-circleci-orb-build-and-test --target main --generate-notes
    ```
    - This pushes the tag, which triggers the CircleCI pipeline that runs the test jobs again and publishes the version to the orb registry.
4. Wait for that pipeline to pass, and check that `circleci orb get eventuate_io/eventuate-gradle-build-and-test` shows the new version as the latest.