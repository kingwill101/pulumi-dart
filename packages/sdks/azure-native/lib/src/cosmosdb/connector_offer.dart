import 'package:pulumi/pulumi.dart' as pulumi;

/// The cassandra connector offer type for the Cosmos DB database C* account.
enum ConnectorOffer(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSmall("Small");

  static ConnectorOffer fromValue(String value) => switch (value) {
    "Small" => .valueSmall,
    _ => throw ArgumentError('Unknown ConnectorOffer value: $value'),
  };
}
