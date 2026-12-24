import 'package:pulumi/pulumi.dart' as pulumi;

enum AuthPolicyPermissionLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("standard"),
  valueAdmin("admin");

  static AuthPolicyPermissionLevel fromValue(String value) => switch (value) {
    "standard" => .valueStandard,
    "admin" => .valueAdmin,
    _ => throw ArgumentError('Unknown AuthPolicyPermissionLevel value: $value'),
  };
}
