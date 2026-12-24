import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol of the destination to where the traffic is redirected
enum FrontDoorRedirectProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  httpOnly("HttpOnly"),
  httpsOnly("HttpsOnly"),
  matchRequest("MatchRequest");

  static FrontDoorRedirectProtocol fromValue(String value) => switch (value) {
    "HttpOnly" => .httpOnly,
    "HttpsOnly" => .httpsOnly,
    "MatchRequest" => .matchRequest,
    _ => throw ArgumentError('Unknown FrontDoorRedirectProtocol value: $value'),
  };
}
