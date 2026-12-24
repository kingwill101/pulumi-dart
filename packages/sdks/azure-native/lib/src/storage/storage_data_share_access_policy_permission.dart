import 'package:pulumi/pulumi.dart' as pulumi;

/// Allowed permissions. Currently, only supported value is Read.
enum StorageDataShareAccessPolicyPermission(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  read("Read");

  static StorageDataShareAccessPolicyPermission fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "Read" => .read,
        _ => throw ArgumentError(
          'Unknown StorageDataShareAccessPolicyPermission value: $value',
        ),
      };
}
