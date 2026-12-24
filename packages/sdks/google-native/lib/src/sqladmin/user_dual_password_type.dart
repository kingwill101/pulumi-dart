import 'package:pulumi/pulumi.dart' as pulumi;

/// Dual password status for the user.
enum UserDualPasswordType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dualPasswordTypeUnspecified("DUAL_PASSWORD_TYPE_UNSPECIFIED"),
  noModifyDualPassword("NO_MODIFY_DUAL_PASSWORD"),
  noDualPassword("NO_DUAL_PASSWORD"),
  dualPassword("DUAL_PASSWORD");

  static UserDualPasswordType fromValue(String value) => switch (value) {
    "DUAL_PASSWORD_TYPE_UNSPECIFIED" => .dualPasswordTypeUnspecified,
    "NO_MODIFY_DUAL_PASSWORD" => .noModifyDualPassword,
    "NO_DUAL_PASSWORD" => .noDualPassword,
    "DUAL_PASSWORD" => .dualPassword,
    _ => throw ArgumentError('Unknown UserDualPasswordType value: $value'),
  };
}
