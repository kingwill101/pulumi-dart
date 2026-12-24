import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the error code if the background copy of a resource created via the CopyStart operation fails.
enum CopyCompletionErrorReason(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  copySourceNotFound("CopySourceNotFound");

  static CopyCompletionErrorReason fromValue(String value) => switch (value) {
    "CopySourceNotFound" => .copySourceNotFound,
    _ => throw ArgumentError('Unknown CopyCompletionErrorReason value: $value'),
  };
}
