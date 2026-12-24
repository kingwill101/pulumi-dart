import 'package:pulumi/pulumi.dart' as pulumi;

enum TaxonomyActivatedPolicyTypesItemDatacatalogV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  policyTypeUnspecified("POLICY_TYPE_UNSPECIFIED"),
  fineGrainedAccessControl("FINE_GRAINED_ACCESS_CONTROL");

  static TaxonomyActivatedPolicyTypesItemDatacatalogV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "POLICY_TYPE_UNSPECIFIED" => .policyTypeUnspecified,
    "FINE_GRAINED_ACCESS_CONTROL" => .fineGrainedAccessControl,
    _ => throw ArgumentError(
      'Unknown TaxonomyActivatedPolicyTypesItemDatacatalogV1beta1 value: $value',
    ),
  };
}
