import 'package:pulumi/pulumi.dart' as pulumi;

/// The detail level.
enum LoggingDetails(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  body("Body");

  static LoggingDetails fromValue(String value) => switch (value) {
    "None" => .none,
    "Body" => .body,
    _ => throw ArgumentError('Unknown LoggingDetails value: $value'),
  };
}
