import 'package:pulumi/pulumi.dart' as pulumi;

/// The provider type.
enum ResourceProviderType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  internal("Internal"),
  external("External"),
  hidden("Hidden"),
  registrationFree("RegistrationFree"),
  legacyRegistrationRequired("LegacyRegistrationRequired"),
  tenantOnly("TenantOnly"),
  authorizationFree("AuthorizationFree");

  static ResourceProviderType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Internal" => .internal,
    "External" => .external,
    "Hidden" => .hidden,
    "RegistrationFree" => .registrationFree,
    "LegacyRegistrationRequired" => .legacyRegistrationRequired,
    "TenantOnly" => .tenantOnly,
    "AuthorizationFree" => .authorizationFree,
    _ => throw ArgumentError('Unknown ResourceProviderType value: $value'),
  };
}
