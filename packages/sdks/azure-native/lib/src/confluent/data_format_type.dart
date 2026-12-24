import 'package:pulumi/pulumi.dart' as pulumi;

/// Kafka Output Data Format Type
enum DataFormatType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aVRO("AVRO"),
  jSON("JSON"),
  sTRING("STRING"),
  bYTES("BYTES"),
  pROTOBUF("PROTOBUF");

  static DataFormatType fromValue(String value) => switch (value) {
    "AVRO" => .aVRO,
    "JSON" => .jSON,
    "STRING" => .sTRING,
    "BYTES" => .bYTES,
    "PROTOBUF" => .pROTOBUF,
    _ => throw ArgumentError('Unknown DataFormatType value: $value'),
  };
}
