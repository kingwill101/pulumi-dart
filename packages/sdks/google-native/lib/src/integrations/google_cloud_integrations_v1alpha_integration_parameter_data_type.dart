import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the parameter.
enum GoogleCloudIntegrationsV1alphaIntegrationParameterDataType(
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

  static GoogleCloudIntegrationsV1alphaIntegrationParameterDataType fromValue(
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
      'Unknown GoogleCloudIntegrationsV1alphaIntegrationParameterDataType value: $value',
    ),
  };
}
