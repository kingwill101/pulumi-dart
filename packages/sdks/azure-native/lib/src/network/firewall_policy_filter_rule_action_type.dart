import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action.
enum FirewallPolicyFilterRuleActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static FirewallPolicyFilterRuleActionType fromValue(String value) =>
      switch (value) {
        "Allow" => .valueAllow,
        "Deny" => .valueDeny,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyFilterRuleActionType value: $value',
        ),
      };
}
