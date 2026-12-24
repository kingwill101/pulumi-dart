import 'package:pulumi/pulumi.dart' as pulumi;

/// The scope where this blueprint definition can be assigned.
enum BlueprintTargetScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSubscription("subscription"),
  valueManagementGroup("managementGroup");

  static BlueprintTargetScope fromValue(String value) => switch (value) {
    "subscription" => .valueSubscription,
    "managementGroup" => .valueManagementGroup,
    _ => throw ArgumentError('Unknown BlueprintTargetScope value: $value'),
  };
}
