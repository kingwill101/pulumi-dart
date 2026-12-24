import 'package:pulumi/pulumi.dart' as pulumi;

/// Category of a managed network Outbound Rule of a cognitive services account.
enum RuleCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  required("Required"),
  recommended("Recommended"),
  userDefined("UserDefined"),
  dependency("Dependency");

  static RuleCategory fromValue(String value) => switch (value) {
    "Required" => .required,
    "Recommended" => .recommended,
    "UserDefined" => .userDefined,
    "Dependency" => .dependency,
    _ => throw ArgumentError('Unknown RuleCategory value: $value'),
  };
}
