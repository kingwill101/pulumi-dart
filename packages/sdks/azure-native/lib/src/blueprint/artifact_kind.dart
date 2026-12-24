import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the kind of blueprint artifact.
enum ArtifactKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTemplate("template"),
  valueRoleAssignment("roleAssignment"),
  valuePolicyAssignment("policyAssignment");

  static ArtifactKind fromValue(String value) => switch (value) {
    "template" => .valueTemplate,
    "roleAssignment" => .valueRoleAssignment,
    "policyAssignment" => .valuePolicyAssignment,
    _ => throw ArgumentError('Unknown ArtifactKind value: $value'),
  };
}
