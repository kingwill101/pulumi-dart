import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction that specifies whether the access rules is inbound/outbound.
enum AccessRuleDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInbound("Inbound"),
  valueOutbound("Outbound");

  static AccessRuleDirection fromValue(String value) => switch (value) {
    "Inbound" => .valueInbound,
    "Outbound" => .valueOutbound,
    _ => throw ArgumentError('Unknown AccessRuleDirection value: $value'),
  };
}
