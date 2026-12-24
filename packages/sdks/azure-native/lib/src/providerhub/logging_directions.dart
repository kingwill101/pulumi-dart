import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction.
enum LoggingDirections(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  request("Request"),
  response("Response");

  static LoggingDirections fromValue(String value) => switch (value) {
    "None" => .none,
    "Request" => .request,
    "Response" => .response,
    _ => throw ArgumentError('Unknown LoggingDirections value: $value'),
  };
}
