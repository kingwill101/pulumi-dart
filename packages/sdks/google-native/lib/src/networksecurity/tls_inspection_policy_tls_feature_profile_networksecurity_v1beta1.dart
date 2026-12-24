import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The selected Profile. If this is not set, then the default value is to allow the broadest set of clients and servers ("PROFILE_COMPATIBLE"). Setting this to more restrictive values may improve security, but may also prevent the TLS inspection proxy from connecting to some clients or servers. Note that Secure Web Proxy does not yet honor this field.
enum TlsInspectionPolicyTlsFeatureProfileNetworksecurityV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  profileUnspecified("PROFILE_UNSPECIFIED"),
  profileCompatible("PROFILE_COMPATIBLE"),
  profileModern("PROFILE_MODERN"),
  profileRestricted("PROFILE_RESTRICTED"),
  profileCustom("PROFILE_CUSTOM");

  static TlsInspectionPolicyTlsFeatureProfileNetworksecurityV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "PROFILE_UNSPECIFIED" => .profileUnspecified,
    "PROFILE_COMPATIBLE" => .profileCompatible,
    "PROFILE_MODERN" => .profileModern,
    "PROFILE_RESTRICTED" => .profileRestricted,
    "PROFILE_CUSTOM" => .profileCustom,
    _ => throw ArgumentError(
      'Unknown TlsInspectionPolicyTlsFeatureProfileNetworksecurityV1beta1 value: $value',
    ),
  };
}
