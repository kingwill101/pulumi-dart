import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable Or Disable state.
enum AllowASOverride(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnable("Enable"),
  valueDisable("Disable");

  static AllowASOverride fromValue(String value) => switch (value) {
    "Enable" => .valueEnable,
    "Disable" => .valueDisable,
    _ => throw ArgumentError('Unknown AllowASOverride value: $value'),
  };
}
