import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the resilient VM deletion status for the virtual machine.
enum ResilientVMDeletionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled"),
  inProgress("InProgress"),
  failed("Failed");

  static ResilientVMDeletionStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    "InProgress" => .inProgress,
    "Failed" => .failed,
    _ => throw ArgumentError('Unknown ResilientVMDeletionStatus value: $value'),
  };
}
