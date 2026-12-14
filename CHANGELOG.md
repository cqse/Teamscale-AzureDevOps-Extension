We use [semantic versioning](http://semver.org/):

- MAJOR version when you make incompatible API changes,
- MINOR version when you add functionality in a backwards-compatible manner, and
- PATCH version when you make backwards compatible bug fixes.

# Next Release
- [fix] organization settings: the option to hide the hint in work items without enabled badges was always shown as disabled
- [fix] updated third party dependencies to recent versions
- [fix] upload task: updated `teamscale-upload`

# 1.5.10
- [fix] work item integration: the hint for work items without enabled badges did not explain the badges or how to hide the section, and the organization option for this hint had an unclear label
- [fix] work item integration: a project that used only a separate test gap or test smell server was reported as not configured
- [fix] work item integration: if the browser blocked third-party cookies, the section kept asking for a login without saying why
- [fix] updated third party dependencies to recent versions

# 1.5.9
- [fix] updated third party dependencies to recent versions

# 1.5.8
- [fix] updated third party dependencies to recent versions

# 1.5.7
- [fix] dashboard widget: a single unreachable server or failed dropdown (project, TGA project, or baseline) collapsed the entire widget configuration form
- [fix] dashboard widget: a separate test gap server could be used even if it was disabled in the project settings
- [fix] dashboard widget: an error message could be stored as the configured TGA project or baseline name, leading to badge requests that could not succeed; such values stored by earlier versions are now ignored
- [fix] updated third party dependencies to recent versions

# 1.5.6
- [fix] dashboard widget: test gap badge showed wrong percentage
- [fix] work item integration: findings and test gap badges linked to list of issues instead of issue details in Teamscale
- [fix] updated third party dependencies to recent versions

# 1.5.5
- [fix] updated third party dependencies to recent versions
- [fix] work item integration: spec-item findings badge resolved to the wrong Teamscale project when multiple projects were configured, showing an "unchanged" churn and linking to a project that did not contain the spec item

# 1.5.4
- [fix] dashboard widget: project and baseline dropdowns only offered one element

# 1.5.3
- [fix] work item integration: findings and test gap badges had outdated links to Teamscale
- [fix] work item integration: spec-item findings badges always showed an "unchanged" findings churn and clicking them led to an error page in Teamscale
- [fix] upload task: updated `teamscale-upload`
- [fix] updated third party dependencies to recent versions

# 1.5.2
- [fix] updated third party dependencies to recent versions

# 1.5.1
- [fix] updated third party dependencies to recent versions

# 1.5.0
- [feature] work item integration: allow configuring the types of work items that should receive a certain badge
- [fix] updated third party dependencies to recent versions

# 1.4.5
- [fix] upload task: `CodeCoverage.exe` was missing

# 1.4.4
- [fix] updated third party dependencies to recent versions

# 1.4.3
- [fix] project settings could not be opened due to `DocumentCollectionDoesNotExistException` when no settings had been stored before
- [fix] updated third party dependencies to recent versions

# 1.4.2
- upload task: added support for Node 20 runners and dropped support for end-of-life Node 6 runners
- [fix] updated third party dependencies to recent versions

# 1.4.1
- [fix] `DocumentDoesNotExistException` when fetching the configured settings in some cases

# 1.4.0
- removed obsolete pull request integration. Please use the [built-in Teamscale pull request integration](https://docs.teamscale.com/howto/connecting-version-control-system/azure-devops-git/) instead.
- [fix] updated third party dependencies to recent versions
- [fix] dashboard widget configuration could not be edited

# 1.3.12
- [fix] upload task: improved logging
- [fix] upload task: ant pattern also matched the upload directory
- [fix] updated third party dependencies to recent versions
- [fix] replaced legacy Teamscale API calls with new ones

# 1.3.11
- [fix] upload task failed when the number of reports was very large

# 1.3.10
- [fix] upload task was not updated to most recent version

# 1.3.8
- [fix] upload task: Does not fail anymore if no files to upload are found
- [fix] updated third party dependencies to recent versions

# 1.3.7
- [fix] updated third party dependencies to recent versions
- [fix] replaced binaries for teamscale-upload with an up-to-date version (9.2.1) 

# 1.3.6
- [feature] support spec-item findings badge
- [feature] upload task: set sensible default file pattern that works for the `DotNetCoreCLI` pipeline task

# 1.3.5
- [fix] updated third-party dependencies to recent versions

# 1.3.4
- [fix] updated third-party dependencies to recent versions

# 1.3.3
- [fix] pull request integration: missing permissions for a project could lead to findings not being displayed for pull requests of another project

# 1.3.2
- [fix] work item integration: the test gap badge for work items was sometimes different from the badge shown in the Teamscale issue perspective

# 1.3.0
- [feature] upload task: use the [teamscale-upload](https://github.com/cqse/teamscale-upload) tool instead of curl for better certificate and error handling

# 1.2.7

This and previous versions had no CHANGELOG yet.


