import 'package:pulumi/pulumi.dart' as pulumi;

/// Endpoint Type.
enum EndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataExplorer("DataExplorer"),
  dataLakeStorage("DataLakeStorage"),
  fabricOneLake("FabricOneLake"),
  kafka("Kafka"),
  localStorage("LocalStorage"),
  mqtt("Mqtt");

  static EndpointType fromValue(String value) => switch (value) {
    "DataExplorer" => .dataExplorer,
    "DataLakeStorage" => .dataLakeStorage,
    "FabricOneLake" => .fabricOneLake,
    "Kafka" => .kafka,
    "LocalStorage" => .localStorage,
    "Mqtt" => .mqtt,
    _ => throw ArgumentError('Unknown EndpointType value: $value'),
  };
}
