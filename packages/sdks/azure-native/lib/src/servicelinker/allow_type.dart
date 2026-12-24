import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow caller client IP to access the target service if true. the property is used when connecting local application to target service.
enum AllowType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("true"),
  valueFalse("false");

  static AllowType fromValue(String value) => switch (value) {
    "true" => .valueTrue,
    "false" => .valueFalse,
    _ => throw ArgumentError('Unknown AllowType value: $value'),
  };
}
