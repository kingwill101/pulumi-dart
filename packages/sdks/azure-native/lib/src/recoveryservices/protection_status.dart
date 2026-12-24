import 'package:pulumi/pulumi.dart' as pulumi;

/// Backup state of this backup item.
enum ProtectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueNotProtected("NotProtected"),
  valueProtecting("Protecting"),
  valueProtected("Protected"),
  valueProtectionFailed("ProtectionFailed");

  static ProtectionStatus fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "NotProtected" => .valueNotProtected,
    "Protecting" => .valueProtecting,
    "Protected" => .valueProtected,
    "ProtectionFailed" => .valueProtectionFailed,
    _ => throw ArgumentError('Unknown ProtectionStatus value: $value'),
  };
}
