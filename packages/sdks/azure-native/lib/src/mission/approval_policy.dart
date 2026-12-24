import 'package:pulumi/pulumi.dart' as pulumi;

/// Approval required for deploying service catalog templates (Required or NotRequired).
enum ApprovalPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  required("Required"),
  notRequired("NotRequired");

  static ApprovalPolicy fromValue(String value) => switch (value) {
    "Required" => .required,
    "NotRequired" => .notRequired,
    _ => throw ArgumentError('Unknown ApprovalPolicy value: $value'),
  };
}
