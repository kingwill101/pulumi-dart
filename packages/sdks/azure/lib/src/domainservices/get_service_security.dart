// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceSecurity({
  /// (Optional) Whether the Kerberos Armoring is enabled.
  required final pulumi.Input<bool> kerberosArmoringEnabled,

  /// (Optional) Whether the Kerberos RC4 Encryption is enabled.
  required final pulumi.Input<bool> kerberosRc4EncryptionEnabled,

  /// Whether legacy NTLM v1 support is enabled.
  required final pulumi.Input<bool> ntlmV1Enabled,

  /// Whether Kerberos password hashes are synchronized to the managed domain.
  required final pulumi.Input<bool> syncKerberosPasswords,

  /// Whether NTLM password hashes are synchronized to the managed domain.
  required final pulumi.Input<bool> syncNtlmPasswords,

  /// Whether on-premises password hashes are synchronized to the managed domain.
  required final pulumi.Input<bool> syncOnPremPasswords,

  /// Whether legacy TLS v1 support is enabled.
  required final pulumi.Input<bool> tlsV1Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kerberosArmoringEnabled': kerberosArmoringEnabled,
      'kerberosRc4EncryptionEnabled': kerberosRc4EncryptionEnabled,
      'ntlmV1Enabled': ntlmV1Enabled,
      'syncKerberosPasswords': syncKerberosPasswords,
      'syncNtlmPasswords': syncNtlmPasswords,
      'syncOnPremPasswords': syncOnPremPasswords,
      'tlsV1Enabled': tlsV1Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kerberosArmoringEnabled: pulumi.decodeInput(
        map['kerberosArmoringEnabled'],
        pulumi.decodeBool,
      ),
      kerberosRc4EncryptionEnabled: pulumi.decodeInput(
        map['kerberosRc4EncryptionEnabled'],
        pulumi.decodeBool,
      ),
      ntlmV1Enabled: pulumi.decodeInput(
        map['ntlmV1Enabled'],
        pulumi.decodeBool,
      ),
      syncKerberosPasswords: pulumi.decodeInput(
        map['syncKerberosPasswords'],
        pulumi.decodeBool,
      ),
      syncNtlmPasswords: pulumi.decodeInput(
        map['syncNtlmPasswords'],
        pulumi.decodeBool,
      ),
      syncOnPremPasswords: pulumi.decodeInput(
        map['syncOnPremPasswords'],
        pulumi.decodeBool,
      ),
      tlsV1Enabled: pulumi.decodeInput(map['tlsV1Enabled'], pulumi.decodeBool),
    );
  }
}
