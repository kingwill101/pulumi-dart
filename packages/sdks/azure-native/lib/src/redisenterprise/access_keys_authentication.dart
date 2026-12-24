import 'package:pulumi/pulumi.dart' as pulumi;

/// This property can be Enabled/Disabled to allow or deny access with the current access keys. Can be updated even after database is created.
enum AccessKeysAuthentication(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static AccessKeysAuthentication fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown AccessKeysAuthentication value: $value'),
  };
}
