import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of data that can be assigned to the label.
enum LabelDescriptorValueType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  string_("STRING"),
  bool_("BOOL"),
  int64("INT64");

  static LabelDescriptorValueType fromValue(String value) => switch (value) {
    "STRING" => .string_,
    "BOOL" => .bool_,
    "INT64" => .int64,
    _ => throw ArgumentError('Unknown LabelDescriptorValueType value: $value'),
  };
}
