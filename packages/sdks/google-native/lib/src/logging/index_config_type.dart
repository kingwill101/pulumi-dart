import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of data in this index.
enum IndexConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  indexTypeUnspecified("INDEX_TYPE_UNSPECIFIED"),
  indexTypeString("INDEX_TYPE_STRING"),
  indexTypeInteger("INDEX_TYPE_INTEGER");

  static IndexConfigType fromValue(String value) => switch (value) {
    "INDEX_TYPE_UNSPECIFIED" => .indexTypeUnspecified,
    "INDEX_TYPE_STRING" => .indexTypeString,
    "INDEX_TYPE_INTEGER" => .indexTypeInteger,
    _ => throw ArgumentError('Unknown IndexConfigType value: $value'),
  };
}
