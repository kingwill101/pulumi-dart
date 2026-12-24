import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the data type of vector.
enum VectorDataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFloat32("float32"),
  valueUint8("uint8"),
  valueInt8("int8"),
  valueFloat16("float16");

  static VectorDataType fromValue(String value) => switch (value) {
    "float32" => .valueFloat32,
    "uint8" => .valueUint8,
    "int8" => .valueInt8,
    "float16" => .valueFloat16,
    _ => throw ArgumentError('Unknown VectorDataType value: $value'),
  };
}
