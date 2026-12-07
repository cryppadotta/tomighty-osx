# Building

The build script compiles the native macOS app from source using Xcode.

## Running

From the repository root, run `./build/build.sh`. The app target uses Apple system
frameworks and builds without CocoaPods. The script builds for the Mac's current
architecture and ad hoc signs `build/target/Tomighty.app` for local use.

If Xcode stalls at `ClangStatCache`, retry with
`./build/build.sh SDK_STAT_CACHE_ENABLE=NO`.

## Packaging
* Update package.sh to change the VERSION variable to the correct version.
* Run package.sh. Tomighty-VERSION.dmg will be created in the folder `target`

## Other Notes

Update application properties such as the version before making a release.
