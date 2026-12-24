// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceSecurity({
  /// Whether to enable Kerberos Armoring. Defaults to `false`.
  final pulumi.Input<bool?>? kerberosArmoringEnabled,

  /// Whether to enable Kerberos RC4 Encryption. Defaults to `false`.
  final pulumi.Input<bool?>? kerberosRc4EncryptionEnabled,

  /// Whether to enable legacy NTLM v1 support. Defaults to `false`.
  final pulumi.Input<bool?>? ntlmV1Enabled,

  /// Whether to synchronize Kerberos password hashes to the managed domain. Defaults to `false`.
  final pulumi.Input<bool?>? syncKerberosPasswords,

  /// Whether to synchronize NTLM password hashes to the managed domain. Defaults to `false`.
  final pulumi.Input<bool?>? syncNtlmPasswords,

  /// Whether to synchronize on-premises password hashes to the managed domain. Defaults to `false`.
  final pulumi.Input<bool?>? syncOnPremPasswords,

  /// Whether to enable legacy TLS v1 support. Defaults to `false`.
  final pulumi.Input<bool?>? tlsV1Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kerberosArmoringEnabled': ?kerberosArmoringEnabled,
      'kerberosRc4EncryptionEnabled': ?kerberosRc4EncryptionEnabled,
      'ntlmV1Enabled': ?ntlmV1Enabled,
      'syncKerberosPasswords': ?syncKerberosPasswords,
      'syncNtlmPasswords': ?syncNtlmPasswords,
      'syncOnPremPasswords': ?syncOnPremPasswords,
      'tlsV1Enabled': ?tlsV1Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kerberosArmoringEnabled: pulumi.decodeOptionalInput(
        map['kerberosArmoringEnabled'],
        pulumi.decodeBool,
      ),
      kerberosRc4EncryptionEnabled: pulumi.decodeOptionalInput(
        map['kerberosRc4EncryptionEnabled'],
        pulumi.decodeBool,
      ),
      ntlmV1Enabled: pulumi.decodeOptionalInput(
        map['ntlmV1Enabled'],
        pulumi.decodeBool,
      ),
      syncKerberosPasswords: pulumi.decodeOptionalInput(
        map['syncKerberosPasswords'],
        pulumi.decodeBool,
      ),
      syncNtlmPasswords: pulumi.decodeOptionalInput(
        map['syncNtlmPasswords'],
        pulumi.decodeBool,
      ),
      syncOnPremPasswords: pulumi.decodeOptionalInput(
        map['syncOnPremPasswords'],
        pulumi.decodeBool,
      ),
      tlsV1Enabled: pulumi.decodeOptionalInput(
        map['tlsV1Enabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
