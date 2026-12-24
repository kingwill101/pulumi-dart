import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the aggregation function to use.
enum FunctionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSum("Sum");

  static FunctionType fromValue(String value) => switch (value) {
    "Sum" => .valueSum,
    _ => throw ArgumentError('Unknown FunctionType value: $value'),
  };
}
