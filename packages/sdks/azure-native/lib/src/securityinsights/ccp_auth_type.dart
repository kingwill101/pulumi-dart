import 'package:pulumi/pulumi.dart' as pulumi;

/// The auth type
enum CcpAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueAPIKey("APIKey"),
  valueOAuth2("OAuth2"),
  valueAWS("AWS"),
  valueGCP("GCP"),
  valueSession("Session"),
  valueJwtToken("JwtToken"),
  valueGitHub("GitHub"),
  valueServiceBus("ServiceBus"),
  valueOracle("Oracle"),
  valueNone("None");

  static CcpAuthType fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "APIKey" => .valueAPIKey,
    "OAuth2" => .valueOAuth2,
    "AWS" => .valueAWS,
    "GCP" => .valueGCP,
    "Session" => .valueSession,
    "JwtToken" => .valueJwtToken,
    "GitHub" => .valueGitHub,
    "ServiceBus" => .valueServiceBus,
    "Oracle" => .valueOracle,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown CcpAuthType value: $value'),
  };
}
