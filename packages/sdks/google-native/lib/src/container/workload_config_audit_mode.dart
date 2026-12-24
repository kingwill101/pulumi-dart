import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets which mode of auditing should be used for the cluster's workloads.
enum WorkloadConfigAuditMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  basic("BASIC"),
  baseline("BASELINE"),
  restricted("RESTRICTED");

  static WorkloadConfigAuditMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "DISABLED" => .disabled,
    "BASIC" => .basic,
    "BASELINE" => .baseline,
    "RESTRICTED" => .restricted,
    _ => throw ArgumentError('Unknown WorkloadConfigAuditMode value: $value'),
  };
}
