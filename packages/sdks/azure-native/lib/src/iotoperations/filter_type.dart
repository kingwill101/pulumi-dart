import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of dataflow operation.
enum FilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  filter("Filter");

  static FilterType fromValue(String value) => switch (value) {
    "Filter" => .filter,
    _ => throw ArgumentError('Unknown FilterType value: $value'),
  };
}
