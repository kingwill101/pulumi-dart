import 'package:pulumi/pulumi.dart' as pulumi;

/// This property represents the choice between SQL Server Core and ESU licenses.
enum LicenseCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCore("Core");

  static LicenseCategory fromValue(String value) => switch (value) {
    "Core" => .valueCore,
    _ => throw ArgumentError('Unknown LicenseCategory value: $value'),
  };
}
