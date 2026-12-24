import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol this rule will use when forwarding traffic to backends.
enum ForwardingProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  httpOnly("HttpOnly"),
  httpsOnly("HttpsOnly"),
  matchRequest("MatchRequest");

  static ForwardingProtocol fromValue(String value) => switch (value) {
    "HttpOnly" => .httpOnly,
    "HttpsOnly" => .httpsOnly,
    "MatchRequest" => .matchRequest,
    _ => throw ArgumentError('Unknown ForwardingProtocol value: $value'),
  };
}
