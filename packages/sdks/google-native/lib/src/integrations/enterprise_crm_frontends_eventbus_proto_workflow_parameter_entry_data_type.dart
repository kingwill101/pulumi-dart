import 'package:pulumi/pulumi.dart' as pulumi;

/// The data type of the parameter.
enum EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryDataType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dataTypeUnspecified("DATA_TYPE_UNSPECIFIED"),
  stringValue("STRING_VALUE"),
  intValue("INT_VALUE"),
  doubleValue("DOUBLE_VALUE"),
  booleanValue("BOOLEAN_VALUE"),
  protoValue("PROTO_VALUE"),
  serializedObjectValue("SERIALIZED_OBJECT_VALUE"),
  stringArray("STRING_ARRAY"),
  intArray("INT_ARRAY"),
  doubleArray("DOUBLE_ARRAY"),
  protoArray("PROTO_ARRAY"),
  protoEnum("PROTO_ENUM"),
  booleanArray("BOOLEAN_ARRAY"),
  protoEnumArray("PROTO_ENUM_ARRAY"),
  bytes("BYTES"),
  bytesArray("BYTES_ARRAY"),
  nonSerializableObject("NON_SERIALIZABLE_OBJECT"),
  jsonValue("JSON_VALUE");

  static EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryDataType
  fromValue(String value) => switch (value) {
    "DATA_TYPE_UNSPECIFIED" => .dataTypeUnspecified,
    "STRING_VALUE" => .stringValue,
    "INT_VALUE" => .intValue,
    "DOUBLE_VALUE" => .doubleValue,
    "BOOLEAN_VALUE" => .booleanValue,
    "PROTO_VALUE" => .protoValue,
    "SERIALIZED_OBJECT_VALUE" => .serializedObjectValue,
    "STRING_ARRAY" => .stringArray,
    "INT_ARRAY" => .intArray,
    "DOUBLE_ARRAY" => .doubleArray,
    "PROTO_ARRAY" => .protoArray,
    "PROTO_ENUM" => .protoEnum,
    "BOOLEAN_ARRAY" => .booleanArray,
    "PROTO_ENUM_ARRAY" => .protoEnumArray,
    "BYTES" => .bytes,
    "BYTES_ARRAY" => .bytesArray,
    "NON_SERIALIZABLE_OBJECT" => .nonSerializableObject,
    "JSON_VALUE" => .jsonValue,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryDataType value: $value',
    ),
  };
}
