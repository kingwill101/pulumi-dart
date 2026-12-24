import 'package:pulumi/pulumi.dart' as pulumi;

/// Enumerates the possible values for the encoding format of capture description. Note: 'AvroDeflate' will be deprecated in New API Version
enum EncodingCaptureDescription(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAvro("Avro"),
  valueAvroDeflate("AvroDeflate");

  static EncodingCaptureDescription fromValue(String value) => switch (value) {
    "Avro" => .valueAvro,
    "AvroDeflate" => .valueAvroDeflate,
    _ => throw ArgumentError(
      'Unknown EncodingCaptureDescription value: $value',
    ),
  };
}
