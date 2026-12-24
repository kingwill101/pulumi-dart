import 'package:pulumi/pulumi.dart' as pulumi;

/// Level at which content is filtered.
enum AllowedContentLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLow("Low"),
  valueMedium("Medium"),
  valueHigh("High");

  static AllowedContentLevel fromValue(String value) => switch (value) {
    "Low" => .valueLow,
    "Medium" => .valueMedium,
    "High" => .valueHigh,
    _ => throw ArgumentError('Unknown AllowedContentLevel value: $value'),
  };
}
