import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The single ProfileType that the SecurityProfile resource configures.
enum SecurityProfileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  profileTypeUnspecified("PROFILE_TYPE_UNSPECIFIED"),
  threatPrevention("THREAT_PREVENTION");

  static SecurityProfileType fromValue(String value) => switch (value) {
    "PROFILE_TYPE_UNSPECIFIED" => .profileTypeUnspecified,
    "THREAT_PREVENTION" => .threatPrevention,
    _ => throw ArgumentError('Unknown SecurityProfileType value: $value'),
  };
}
