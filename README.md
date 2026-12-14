Plugin for Azure DevOps that provides

- Work Item integration that shows Findings Churn and Test Gap badges for each work item
- Dashboard Widget that shows Findings Churn and Test Gap badges for the project
- Pipeline Task to upload coverage, findings, and other reports to Teamscale (located in [reportUploadTask](./reportUploadTask), targets NodeJS)

# Building

We recommend editing with VS Code.

To compile the code:

```bash
npm run build
```

To package as a .vsix:

```bash
npm run package
```

# Testing

## Unit Tests

To run all unit tests:

```bash
npm test
```

## Manual Tests

Please refer to [our wiki](https://cqse.atlassian.net/wiki/spaces/TS/pages/3035267078/K2+Azure+DevOps+Extension+Testing).

# Publishing

To publish the extension publicly, first obtain an access token for our Azure DevOps space.
Log into <https://cqse.visualstudio.com>, then click _User settings_ (icon in the navigation bar) > _Personal access tokens_.
Create a token with these settings:

- Organization: *All accessible organizations*
- all permissions for Marketplace (you need to click _show all scopes_ for this to show up)

Then, create a file called `token` containing this access token in the root directory of the repository.


Before publishing, please update the CHANGELOG.md file and choose a proper version number based on semantic versioning. 
Then, enter that number in both `package.json`, `vss-extension.json`, `reportUploadTask/package.json` and `reportUploadTask/task.json` in the corresponding `version` fields.

```bash
npm run publish
```

On linux you might have to replace every occurrence of `$(npm bin)/tsc` and `$(npm bin)/tfx` in package.json as well as
reportUploadTask/package.json with the local location of `tsc` and `tfx`. If the location is part of your `PATH`
removing `$(npbm bin)/` should suffice.

This will make the built package publicly available on the Marketplace.

# Distributed Binaries

We distribute both [teamscale-upload](https://github.com/cqse/teamscale-upload) and CodeCoverage.exe with this extension to make it work "out of the box" without additional dependencies.

They are not committed to the repository. [fetch_dependencies.sh](./reportUploadTask/fetch_dependencies.sh) downloads them, and `npm run restore` (and therefore `build`, `package` and `test`) runs it.

To update teamscale-upload, change `TEAMSCALE_UPLOAD_VERSION` in the script, together with the SHA-256 checksums of the Linux and Windows zips listed on the [release page](https://github.com/cqse/teamscale-upload/releases).
To update CodeCoverage.exe, change `CODE_COVERAGE_VERSION` in the script, together with `CODE_COVERAGE_SHA512`, the package's base64 SHA-512 hash. The nuget.org package page doesn't show this hash. It's the `packageHash` in the package's catalog entry in NuGet's API: open `https://api.nuget.org/v3/registration5-semver1/microsoft.codecoverage/<version>.json` and follow its `catalogEntry` link.
The script fails if a download doesn't match its checksum.

