import 'package:pulumi/pulumi.dart' as pulumi;

/// Devbox disk encryption enable or disable status. Indicates if Devbox disks encryption using DevCenter CMK is enabled or not.
enum DevboxDisksEncryptionEnableStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static DevboxDisksEncryptionEnableStatus fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown DevboxDisksEncryptionEnableStatus value: $value',
        ),
      };
}
