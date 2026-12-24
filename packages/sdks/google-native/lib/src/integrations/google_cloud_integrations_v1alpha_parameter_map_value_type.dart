import 'package:pulumi/pulumi.dart' as pulumi;

/// Option to specify value type for all entries of the map. If provided then field types for all entries must conform to this.
enum GoogleCloudIntegrationsV1alphaParameterMapValueType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  integrationParameterDataTypeUnspecified(
    "INTEGRATION_PARAMETER_DATA_TYPE_UNSPECIFIED",
  ),
  stringValue("STRING_VALUE"),
  intValue("INT_VALUE"),
  doubleValue("DOUBLE_VALUE"),
  booleanValue("BOOLEAN_VALUE"),
  stringArray("STRING_ARRAY"),
  intArray("INT_ARRAY"),
  doubleArray("DOUBLE_ARRAY"),
  booleanArray("BOOLEAN_ARRAY"),
  jsonValue("JSON_VALUE"),
  protoValue("PROTO_VALUE"),
  protoArray("PROTO_ARRAY");

  static GoogleCloudIntegrationsV1alphaParameterMapValueType fromValue(
    String value,
  ) => switch (value) {
    "INTEGRATION_PARAMETER_DATA_TYPE_UNSPECIFIED" =>
      .integrationParameterDataTypeUnspecified,
    "STRING_VALUE" => .stringValue,
    "INT_VALUE" => .intValue,
    "DOUBLE_VALUE" => .doubleValue,
    "BOOLEAN_VALUE" => .booleanValue,
    "STRING_ARRAY" => .stringArray,
    "INT_ARRAY" => .intArray,
    "DOUBLE_ARRAY" => .doubleArray,
    "BOOLEAN_ARRAY" => .booleanArray,
    "JSON_VALUE" => .jsonValue,
    "PROTO_VALUE" => .protoValue,
    "PROTO_ARRAY" => .protoArray,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaParameterMapValueType value: $value',
    ),
  };
}
