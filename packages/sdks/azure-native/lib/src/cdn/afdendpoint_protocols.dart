import 'package:pulumi/pulumi.dart' as pulumi;

/// Supported protocols for the customer's endpoint.
enum AFDEndpointProtocols(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  http("Http"),
  https("Https");

  static AFDEndpointProtocols fromValue(String value) => switch (value) {
    "Http" => .http,
    "Https" => .https,
    _ => throw ArgumentError('Unknown AFDEndpointProtocols value: $value'),
  };
}
