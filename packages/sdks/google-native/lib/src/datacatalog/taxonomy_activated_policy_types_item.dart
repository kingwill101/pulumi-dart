import 'package:pulumi/pulumi.dart' as pulumi;

enum TaxonomyActivatedPolicyTypesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  policyTypeUnspecified("POLICY_TYPE_UNSPECIFIED"),
  fineGrainedAccessControl("FINE_GRAINED_ACCESS_CONTROL");

  static TaxonomyActivatedPolicyTypesItem fromValue(String value) =>
      switch (value) {
        "POLICY_TYPE_UNSPECIFIED" => .policyTypeUnspecified,
        "FINE_GRAINED_ACCESS_CONTROL" => .fineGrainedAccessControl,
        _ => throw ArgumentError(
          'Unknown TaxonomyActivatedPolicyTypesItem value: $value',
        ),
      };
}
