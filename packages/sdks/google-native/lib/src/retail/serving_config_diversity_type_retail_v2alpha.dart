import 'package:pulumi/pulumi.dart' as pulumi;

/// What kind of diversity to use - data driven or rule based. If unset, the server behavior defaults to RULE_BASED_DIVERSITY.
enum ServingConfigDiversityTypeRetailV2alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  diversityTypeUnspecified("DIVERSITY_TYPE_UNSPECIFIED"),
  ruleBasedDiversity("RULE_BASED_DIVERSITY"),
  dataDrivenDiversity("DATA_DRIVEN_DIVERSITY");

  static ServingConfigDiversityTypeRetailV2alpha fromValue(String value) =>
      switch (value) {
        "DIVERSITY_TYPE_UNSPECIFIED" => .diversityTypeUnspecified,
        "RULE_BASED_DIVERSITY" => .ruleBasedDiversity,
        "DATA_DRIVEN_DIVERSITY" => .dataDrivenDiversity,
        _ => throw ArgumentError(
          'Unknown ServingConfigDiversityTypeRetailV2alpha value: $value',
        ),
      };
}
