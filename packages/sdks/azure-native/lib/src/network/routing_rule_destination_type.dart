import 'package:pulumi/pulumi.dart' as pulumi;

/// Destination type.
enum RoutingRuleDestinationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAddressPrefix("AddressPrefix"),
  valueServiceTag("ServiceTag");

  static RoutingRuleDestinationType fromValue(String value) => switch (value) {
    "AddressPrefix" => .valueAddressPrefix,
    "ServiceTag" => .valueServiceTag,
    _ => throw ArgumentError(
      'Unknown RoutingRuleDestinationType value: $value',
    ),
  };
}
