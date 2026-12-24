import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of the endpoint for the data connection
enum DataConnectionKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEventHub("EventHub"),
  valueEventGrid("EventGrid"),
  valueIotHub("IotHub"),
  valueCosmosDb("CosmosDb");

  static DataConnectionKind fromValue(String value) => switch (value) {
    "EventHub" => .valueEventHub,
    "EventGrid" => .valueEventGrid,
    "IotHub" => .valueIotHub,
    "CosmosDb" => .valueCosmosDb,
    _ => throw ArgumentError('Unknown DataConnectionKind value: $value'),
  };
}
