import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag indicates if this package is in preview.
enum Flag(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("true"),
  valueFalse("false");

  static Flag fromValue(String value) => switch (value) {
    "true" => .valueTrue,
    "false" => .valueFalse,
    _ => throw ArgumentError('Unknown Flag value: $value'),
  };
}
