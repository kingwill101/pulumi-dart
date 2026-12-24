import 'package:pulumi/pulumi.dart' as pulumi;

/// JIT approval mode.
enum JitApprovalMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueAutoApprove("AutoApprove"),
  valueManualApprove("ManualApprove");

  static JitApprovalMode fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "AutoApprove" => .valueAutoApprove,
    "ManualApprove" => .valueManualApprove,
    _ => throw ArgumentError('Unknown JitApprovalMode value: $value'),
  };
}
