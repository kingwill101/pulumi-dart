import 'package:pulumi/pulumi.dart' as pulumi;

/// The owner type for the governance rule owner source
enum GovernanceRuleOwnerSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  byTag("ByTag"),
  manually("Manually");

  static GovernanceRuleOwnerSourceType fromValue(String value) =>
      switch (value) {
        "ByTag" => .byTag,
        "Manually" => .manually,
        _ => throw ArgumentError(
          'Unknown GovernanceRuleOwnerSourceType value: $value',
        ),
      };
}
