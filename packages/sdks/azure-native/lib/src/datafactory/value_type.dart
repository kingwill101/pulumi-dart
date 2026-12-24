import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of value copied from source.
enum ValueType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actual("actual"),
  display("display");

  static ValueType fromValue(String value) => switch (value) {
    "actual" => .actual,
    "display" => .display,
    _ => throw ArgumentError('Unknown ValueType value: $value'),
  };
}
