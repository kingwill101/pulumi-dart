import 'package:pulumi/pulumi.dart' as pulumi;

/// A value indicating whether multi-VM sync has to be enabled. Value should be 'Enabled' or 'Disabled'.
enum SetMultiVmSyncStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnable("Enable"),
  valueDisable("Disable");

  static SetMultiVmSyncStatus fromValue(String value) => switch (value) {
    "Enable" => .valueEnable,
    "Disable" => .valueDisable,
    _ => throw ArgumentError('Unknown SetMultiVmSyncStatus value: $value'),
  };
}
