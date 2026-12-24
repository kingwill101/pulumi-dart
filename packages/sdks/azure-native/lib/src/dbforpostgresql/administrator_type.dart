import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of administrator.
enum AdministratorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActiveDirectory("ActiveDirectory");

  static AdministratorType fromValue(String value) => switch (value) {
    "ActiveDirectory" => .valueActiveDirectory,
    _ => throw ArgumentError('Unknown AdministratorType value: $value'),
  };
}
