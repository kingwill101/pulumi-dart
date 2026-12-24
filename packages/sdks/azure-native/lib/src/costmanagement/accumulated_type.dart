import 'package:pulumi/pulumi.dart' as pulumi;

/// Show costs accumulated over time.
enum AccumulatedType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("true"),
  valueFalse("false");

  static AccumulatedType fromValue(String value) => switch (value) {
    "true" => .valueTrue,
    "false" => .valueFalse,
    _ => throw ArgumentError('Unknown AccumulatedType value: $value'),
  };
}
