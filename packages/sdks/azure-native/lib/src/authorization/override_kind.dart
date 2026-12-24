import 'package:pulumi/pulumi.dart' as pulumi;

/// The override kind.
enum OverrideKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePolicyEffect("policyEffect"),
  valueDefinitionVersion("definitionVersion");

  static OverrideKind fromValue(String value) => switch (value) {
    "policyEffect" => .valuePolicyEffect,
    "definitionVersion" => .valueDefinitionVersion,
    _ => throw ArgumentError('Unknown OverrideKind value: $value'),
  };
}
