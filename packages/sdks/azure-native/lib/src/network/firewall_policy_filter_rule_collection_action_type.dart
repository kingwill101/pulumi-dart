import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action.
enum FirewallPolicyFilterRuleCollectionActionType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static FirewallPolicyFilterRuleCollectionActionType fromValue(String value) =>
      switch (value) {
        "Allow" => .valueAllow,
        "Deny" => .valueDeny,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyFilterRuleCollectionActionType value: $value',
        ),
      };
}
