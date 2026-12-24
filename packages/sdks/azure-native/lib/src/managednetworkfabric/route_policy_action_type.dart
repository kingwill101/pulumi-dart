import 'package:pulumi/pulumi.dart' as pulumi;

/// Action type. Example: Permit | Deny | Continue.
enum RoutePolicyActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePermit("Permit"),
  valueDeny("Deny"),
  valueContinue("Continue");

  static RoutePolicyActionType fromValue(String value) => switch (value) {
    "Permit" => .valuePermit,
    "Deny" => .valueDeny,
    "Continue" => .valueContinue,
    _ => throw ArgumentError('Unknown RoutePolicyActionType value: $value'),
  };
}
