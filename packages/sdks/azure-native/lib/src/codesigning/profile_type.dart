import 'package:pulumi/pulumi.dart' as pulumi;

/// Profile type of the certificate.
enum ProfileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  publicTrust("PublicTrust"),
  privateTrust("PrivateTrust"),
  privateTrustCIPolicy("PrivateTrustCIPolicy"),
  vBSEnclave("VBSEnclave"),
  publicTrustTest("PublicTrustTest");

  static ProfileType fromValue(String value) => switch (value) {
    "PublicTrust" => .publicTrust,
    "PrivateTrust" => .privateTrust,
    "PrivateTrustCIPolicy" => .privateTrustCIPolicy,
    "VBSEnclave" => .vBSEnclave,
    "PublicTrustTest" => .publicTrustTest,
    _ => throw ArgumentError('Unknown ProfileType value: $value'),
  };
}
