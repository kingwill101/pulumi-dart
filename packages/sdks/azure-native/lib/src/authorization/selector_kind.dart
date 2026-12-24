import 'package:pulumi/pulumi.dart' as pulumi;

/// The selector kind.
enum SelectorKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueResourceLocation("resourceLocation"),
  valueResourceType("resourceType"),
  valueResourceWithoutLocation("resourceWithoutLocation"),
  valuePolicyDefinitionReferenceId("policyDefinitionReferenceId");

  static SelectorKind fromValue(String value) => switch (value) {
    "resourceLocation" => .valueResourceLocation,
    "resourceType" => .valueResourceType,
    "resourceWithoutLocation" => .valueResourceWithoutLocation,
    "policyDefinitionReferenceId" => .valuePolicyDefinitionReferenceId,
    _ => throw ArgumentError('Unknown SelectorKind value: $value'),
  };
}
