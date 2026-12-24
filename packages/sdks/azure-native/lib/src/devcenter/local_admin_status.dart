import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether owners of Dev Boxes in this pool are added as local administrators on the Dev Box.
enum LocalAdminStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static LocalAdminStatus fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown LocalAdminStatus value: $value'),
  };
}
