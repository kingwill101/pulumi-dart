# Changelog

## 0.2.1

- Include the `pulumi-dart-faas-functions` agent skill and document how to install it.
- Update the Cloud Run binary upload example dependency.

## 0.2.0

- **Breaking:** removed `DartBuildArchive`, `DartBuildArchiveArgs`, and the
  old `DartBuildTarget` types. Local builds now live in `pulumi_dart_build`:
  use `DartBuildArchive`/`DartBuildBuilder` from that package (entry point
  moves onto the target, OS/arch become enums) and feed its `archive`
  output into `DartFunctionSource.archive` as before.

## 0.1.0

- Initial Dart-first FaaS components for AWS Lambda and Google Cloud Run.
- Add strongly typed image, archive, and AWS-native S3 source variants.
- Support local and signed remote archives from R2 and other object stores.
- Add typed targets for every `dart compile` frontend and `dart build cli`.
- Discover the active Dart or FVM SDK from `PATH` for local builds.
- Detect `build_runner` projects and rebuild archives when Dart inputs change.
