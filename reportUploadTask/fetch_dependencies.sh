#!/bin/bash
# Downloads the tools that are bundled with the upload task (see "Distributed Binaries" in the README).
set -e # fail this script if any of its commands fail

CODE_COVERAGE_VERSION=16.0.1
# Base64 SHA-512 hash of the NuGet package, as NuGet publishes it in the package's catalog entry (see the README)
CODE_COVERAGE_SHA512=HEdO9Lyje8ehjMU985e6vZFETAv337R7wukZXng35hhVdTDoSs3OLC/h5guQWhdDyQ+cN9uKUTK3H1GUKTjrYA==

TEAMSCALE_UPLOAD_VERSION=v2.11.2
# SHA-256 checksums of the release assets, as shown on https://github.com/cqse/teamscale-upload/releases
TEAMSCALE_UPLOAD_LINUX_SHA256=c519f0f42c99d41bcc8a7b732c5fe43c74ff6f943947aee1a26ac309d8cab540
TEAMSCALE_UPLOAD_WINDOWS_SHA256=03a0dada52d3b777f38a78233a784a661aecfc093e8c352ac302fe309ce45d18

cd "$(dirname "$0")"

# Fails the script if the given actual checksum of the given file differs from the expected one.
function verify_checksum() {
	local file=$1
	local expected=$2
	local actual=$3
	if [ "$actual" != "$expected" ]; then
		echo "Checksum mismatch for $file: expected $expected but was $actual" >&2
		exit 1
	fi
}

# Fails the script if the given file does not have the given SHA-256 checksum (hex, as GitHub shows it).
function verify_sha256() {
	local file=$1
	local actual
	if command -v sha256sum > /dev/null; then
		actual=$(sha256sum "$file" | cut -d ' ' -f 1)
	else
		actual=$(shasum -a 256 "$file" | cut -d ' ' -f 1)
	fi
	verify_checksum "$file" "$2" "$actual"
}

# Fails the script if the given file does not have the given SHA-512 hash (base64, as NuGet publishes it).
function verify_sha512_base64() {
	local file=$1
	verify_checksum "$file" "$2" "$(openssl dgst -sha512 -binary "$file" | openssl base64 -A)"
}

function fetch_code_coverage() {
	echo "Downloading CodeCoverage $CODE_COVERAGE_VERSION"
	curl -fL "https://www.nuget.org/api/v2/package/Microsoft.CodeCoverage/$CODE_COVERAGE_VERSION" -o tmp/microsoft.coverage.nupkg
	verify_sha512_base64 tmp/microsoft.coverage.nupkg "$CODE_COVERAGE_SHA512"
	unzip -q tmp/microsoft.coverage.nupkg -d tmp/microsoft.coverage
	rm -rf CodeCoverage
	mv tmp/microsoft.coverage/build/netstandard1.0/CodeCoverage .
}

# Fetches the teamscale-upload distribution for the given platform (linux or windows) to teamscaleUpload/teamscale-upload-<platform>.
function fetch_teamscale_upload() {
	local platform=$1
	local sha256=$2
	local zip="tmp/teamscale-upload-$platform.zip"
	echo "Downloading teamscale-upload $TEAMSCALE_UPLOAD_VERSION for $platform"
	curl -fL "https://github.com/cqse/teamscale-upload/releases/download/$TEAMSCALE_UPLOAD_VERSION/teamscale-upload-$platform-x86_64.zip" -o "$zip"
	verify_sha256 "$zip" "$sha256"
	unzip -q "$zip" -d "tmp/teamscale-upload-$platform"
	rm -rf "teamscaleUpload/teamscale-upload-$platform"
	mv "tmp/teamscale-upload-$platform/teamscale-upload" "teamscaleUpload/teamscale-upload-$platform"
}

rm -rf tmp
mkdir tmp
fetch_code_coverage
fetch_teamscale_upload linux "$TEAMSCALE_UPLOAD_LINUX_SHA256"
fetch_teamscale_upload windows "$TEAMSCALE_UPLOAD_WINDOWS_SHA256"
rm -r tmp
