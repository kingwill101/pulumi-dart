import 'package:pulumi/pulumi.dart' as pulumi;

/// The governance rule source, what the rule affects, e.g. Assessments
enum GovernanceRuleSourceResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  assessments("Assessments");

  static GovernanceRuleSourceResourceType fromValue(String value) =>
      switch (value) {
        "Assessments" => .assessments,
        _ => throw ArgumentError(
          'Unknown GovernanceRuleSourceResourceType value: $value',
        ),
      };
}
