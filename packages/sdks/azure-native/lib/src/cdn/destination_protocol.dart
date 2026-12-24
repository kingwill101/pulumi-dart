import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol to use for the redirect. The default value is MatchRequest
enum DestinationProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  matchRequest("MatchRequest"),
  http("Http"),
  https("Https");

  static DestinationProtocol fromValue(String value) => switch (value) {
    "MatchRequest" => .matchRequest,
    "Http" => .http,
    "Https" => .https,
    _ => throw ArgumentError('Unknown DestinationProtocol value: $value'),
  };
}
