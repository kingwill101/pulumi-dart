import 'package:pulumi/pulumi.dart' as pulumi;

/// The field type.
enum FieldKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnknown("TYPE_UNKNOWN"),
  typeDouble("TYPE_DOUBLE"),
  typeFloat("TYPE_FLOAT"),
  typeInt64("TYPE_INT64"),
  typeUint64("TYPE_UINT64"),
  typeInt32("TYPE_INT32"),
  typeFixed64("TYPE_FIXED64"),
  typeFixed32("TYPE_FIXED32"),
  typeBool("TYPE_BOOL"),
  typeString("TYPE_STRING"),
  typeGroup("TYPE_GROUP"),
  typeMessage("TYPE_MESSAGE"),
  typeBytes("TYPE_BYTES"),
  typeUint32("TYPE_UINT32"),
  typeEnum("TYPE_ENUM"),
  typeSfixed32("TYPE_SFIXED32"),
  typeSfixed64("TYPE_SFIXED64"),
  typeSint32("TYPE_SINT32"),
  typeSint64("TYPE_SINT64");

  static FieldKind fromValue(String value) => switch (value) {
    "TYPE_UNKNOWN" => .typeUnknown,
    "TYPE_DOUBLE" => .typeDouble,
    "TYPE_FLOAT" => .typeFloat,
    "TYPE_INT64" => .typeInt64,
    "TYPE_UINT64" => .typeUint64,
    "TYPE_INT32" => .typeInt32,
    "TYPE_FIXED64" => .typeFixed64,
    "TYPE_FIXED32" => .typeFixed32,
    "TYPE_BOOL" => .typeBool,
    "TYPE_STRING" => .typeString,
    "TYPE_GROUP" => .typeGroup,
    "TYPE_MESSAGE" => .typeMessage,
    "TYPE_BYTES" => .typeBytes,
    "TYPE_UINT32" => .typeUint32,
    "TYPE_ENUM" => .typeEnum,
    "TYPE_SFIXED32" => .typeSfixed32,
    "TYPE_SFIXED64" => .typeSfixed64,
    "TYPE_SINT32" => .typeSint32,
    "TYPE_SINT64" => .typeSint64,
    _ => throw ArgumentError('Unknown FieldKind value: $value'),
  };
}
