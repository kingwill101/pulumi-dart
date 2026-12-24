import 'package:pulumi/pulumi.dart' as pulumi;

/// If there is a validation error and this field is set to 'cleanup', the build VM and associated network resources will be cleaned up. This is the default behavior. If there is a validation error and this field is set to 'abort', the build VM will be preserved.
enum OnBuildError(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCleanup("cleanup"),
  valueAbort("abort");

  static OnBuildError fromValue(String value) => switch (value) {
    "cleanup" => .valueCleanup,
    "abort" => .valueAbort,
    _ => throw ArgumentError('Unknown OnBuildError value: $value'),
  };
}
