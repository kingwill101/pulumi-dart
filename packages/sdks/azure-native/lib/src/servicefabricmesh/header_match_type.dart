import 'package:pulumi/pulumi.dart' as pulumi;

/// how to match header value
enum HeaderMatchType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueExact("exact");

  static HeaderMatchType fromValue(String value) => switch (value) {
    "exact" => .valueExact,
    _ => throw ArgumentError('Unknown HeaderMatchType value: $value'),
  };
}
