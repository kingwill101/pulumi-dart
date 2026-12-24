import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether outbound access is permitted for the specified URI pattern.
enum OutboundAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static OutboundAccess fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown OutboundAccess value: $value'),
  };
}
