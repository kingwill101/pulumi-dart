import 'package:pulumi/pulumi.dart' as pulumi;

/// Inbound SSO behavior.
enum InboundSsoAssignmentSsoMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ssoModeUnspecified("SSO_MODE_UNSPECIFIED"),
  ssoOff("SSO_OFF"),
  samlSso("SAML_SSO"),
  domainWideSamlIfEnabled("DOMAIN_WIDE_SAML_IF_ENABLED");

  static InboundSsoAssignmentSsoMode fromValue(String value) => switch (value) {
    "SSO_MODE_UNSPECIFIED" => .ssoModeUnspecified,
    "SSO_OFF" => .ssoOff,
    "SAML_SSO" => .samlSso,
    "DOMAIN_WIDE_SAML_IF_ENABLED" => .domainWideSamlIfEnabled,
    _ => throw ArgumentError(
      'Unknown InboundSsoAssignmentSsoMode value: $value',
    ),
  };
}
