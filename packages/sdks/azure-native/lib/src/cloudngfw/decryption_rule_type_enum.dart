import 'package:pulumi/pulumi.dart' as pulumi;

/// enable or disable decryption
enum DecryptionRuleTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSSLOutboundInspection("SSLOutboundInspection"),
  valueSSLInboundInspection("SSLInboundInspection"),
  valueNone("None");

  static DecryptionRuleTypeEnum fromValue(String value) => switch (value) {
    "SSLOutboundInspection" => .valueSSLOutboundInspection,
    "SSLInboundInspection" => .valueSSLInboundInspection,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown DecryptionRuleTypeEnum value: $value'),
  };
}
