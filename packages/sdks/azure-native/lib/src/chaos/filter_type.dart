import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum that discriminates between filter types. Currently only `Simple` type is supported.
enum FilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSimple("Simple");

  static FilterType fromValue(String value) => switch (value) {
    "Simple" => .valueSimple,
    _ => throw ArgumentError('Unknown FilterType value: $value'),
  };
}
