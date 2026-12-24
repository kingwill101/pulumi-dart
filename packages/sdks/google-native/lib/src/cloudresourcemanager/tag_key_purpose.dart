import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. A purpose denotes that this Tag is intended for use in policies of a specific policy engine, and will involve that policy engine in management operations involving this Tag. A purpose does not grant a policy engine exclusive rights to the Tag, and it may be referenced by other policy engines. A purpose cannot be changed once set.
enum TagKeyPurpose(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  purposeUnspecified("PURPOSE_UNSPECIFIED"),
  gceFirewall("GCE_FIREWALL"),
  dataGovernance("DATA_GOVERNANCE");

  static TagKeyPurpose fromValue(String value) => switch (value) {
    "PURPOSE_UNSPECIFIED" => .purposeUnspecified,
    "GCE_FIREWALL" => .gceFirewall,
    "DATA_GOVERNANCE" => .dataGovernance,
    _ => throw ArgumentError('Unknown TagKeyPurpose value: $value'),
  };
}
