import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSPrivilegesRequired(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  privilegesRequiredUnspecified("PRIVILEGES_REQUIRED_UNSPECIFIED"),
  privilegesRequiredNone("PRIVILEGES_REQUIRED_NONE"),
  privilegesRequiredLow("PRIVILEGES_REQUIRED_LOW"),
  privilegesRequiredHigh("PRIVILEGES_REQUIRED_HIGH");

  static CVSSPrivilegesRequired fromValue(String value) => switch (value) {
    "PRIVILEGES_REQUIRED_UNSPECIFIED" => .privilegesRequiredUnspecified,
    "PRIVILEGES_REQUIRED_NONE" => .privilegesRequiredNone,
    "PRIVILEGES_REQUIRED_LOW" => .privilegesRequiredLow,
    "PRIVILEGES_REQUIRED_HIGH" => .privilegesRequiredHigh,
    _ => throw ArgumentError('Unknown CVSSPrivilegesRequired value: $value'),
  };
}
