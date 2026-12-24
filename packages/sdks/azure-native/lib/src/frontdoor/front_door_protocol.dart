import 'package:pulumi/pulumi.dart' as pulumi;

/// Accepted protocol schemes.
enum FrontDoorProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  http("Http"),
  https("Https");

  static FrontDoorProtocol fromValue(String value) => switch (value) {
    "Http" => .http,
    "Https" => .https,
    _ => throw ArgumentError('Unknown FrontDoorProtocol value: $value'),
  };
}
