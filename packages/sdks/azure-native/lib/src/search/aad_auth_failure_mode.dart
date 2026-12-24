import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes what response the data plane API of a search service would send for requests that failed authentication.
enum AadAuthFailureMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  http403("http403"),
  http401WithBearerChallenge("http401WithBearerChallenge");

  static AadAuthFailureMode fromValue(String value) => switch (value) {
    "http403" => .http403,
    "http401WithBearerChallenge" => .http401WithBearerChallenge,
    _ => throw ArgumentError('Unknown AadAuthFailureMode value: $value'),
  };
}
