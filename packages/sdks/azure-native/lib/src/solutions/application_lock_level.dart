import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed application lock level.
enum ApplicationLockLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCanNotDelete("CanNotDelete"),
  valueReadOnly("ReadOnly"),
  valueNone("None");

  static ApplicationLockLevel fromValue(String value) => switch (value) {
    "CanNotDelete" => .valueCanNotDelete,
    "ReadOnly" => .valueReadOnly,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown ApplicationLockLevel value: $value'),
  };
}
