import 'package:pulumi/pulumi.dart' as pulumi;

/// Domain state.
enum CustomDomainState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  customDomainStateUnspecified("CUSTOM_DOMAIN_STATE_UNSPECIFIED"),
  unverified("UNVERIFIED"),
  verified("VERIFIED"),
  modifying("MODIFYING"),
  available("AVAILABLE"),
  unavailable("UNAVAILABLE"),
  unknown("UNKNOWN");

  static CustomDomainState fromValue(String value) => switch (value) {
    "CUSTOM_DOMAIN_STATE_UNSPECIFIED" => .customDomainStateUnspecified,
    "UNVERIFIED" => .unverified,
    "VERIFIED" => .verified,
    "MODIFYING" => .modifying,
    "AVAILABLE" => .available,
    "UNAVAILABLE" => .unavailable,
    "UNKNOWN" => .unknown,
    _ => throw ArgumentError('Unknown CustomDomainState value: $value'),
  };
}
