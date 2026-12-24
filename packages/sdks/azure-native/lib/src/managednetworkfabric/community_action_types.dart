import 'package:pulumi/pulumi.dart' as pulumi;

/// Default action that needs to be applied when no condition is matched. Example: Permit | Deny.
enum CommunityActionTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePermit("Permit"),
  valueDeny("Deny");

  static CommunityActionTypes fromValue(String value) => switch (value) {
    "Permit" => .valuePermit,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown CommunityActionTypes value: $value'),
  };
}
