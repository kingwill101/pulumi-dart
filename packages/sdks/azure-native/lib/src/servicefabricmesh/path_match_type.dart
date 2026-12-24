import 'package:pulumi/pulumi.dart' as pulumi;

/// how to match value in the Uri
enum PathMatchType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrefix("prefix");

  static PathMatchType fromValue(String value) => switch (value) {
    "prefix" => .valuePrefix,
    _ => throw ArgumentError('Unknown PathMatchType value: $value'),
  };
}
