// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Domain Security Settings
class DomainSecuritySettingsResponse {
  /// A flag to determine whether or not ChannelBinding is enabled or disabled.
  final pulumi.Input<String?>? channelBinding;

  /// A flag to determine whether or not KerberosArmoring is enabled or disabled.
  final pulumi.Input<String?>? kerberosArmoring;

  /// A flag to determine whether or not KerberosRc4Encryption is enabled or disabled.
  final pulumi.Input<String?>? kerberosRc4Encryption;

  /// A flag to determine whether or not LdapSigning is enabled or disabled.
  final pulumi.Input<String?>? ldapSigning;

  /// A flag to determine whether or not NtlmV1 is enabled or disabled.
  final pulumi.Input<String?>? ntlmV1;

  /// A flag to determine whether or not SyncKerberosPasswords is enabled or disabled.
  final pulumi.Input<String?>? syncKerberosPasswords;

  /// A flag to determine whether or not SyncNtlmPasswords is enabled or disabled.
  final pulumi.Input<String?>? syncNtlmPasswords;

  /// A flag to determine whether or not SyncOnPremPasswords is enabled or disabled.
  final pulumi.Input<String?>? syncOnPremPasswords;

  /// A flag to determine whether or not TlsV1 is enabled or disabled.
  final pulumi.Input<String?>? tlsV1;

  /// Creates a new [DomainSecuritySettingsResponse].
  /// [channelBinding] A flag to determine whether or not ChannelBinding is enabled or disabled.
  /// [kerberosArmoring] A flag to determine whether or not KerberosArmoring is enabled or disabled.
  /// [kerberosRc4Encryption] A flag to determine whether or not KerberosRc4Encryption is enabled or disabled.
  /// [ldapSigning] A flag to determine whether or not LdapSigning is enabled or disabled.
  /// [ntlmV1] A flag to determine whether or not NtlmV1 is enabled or disabled.
  /// [syncKerberosPasswords] A flag to determine whether or not SyncKerberosPasswords is enabled or disabled.
  /// [syncNtlmPasswords] A flag to determine whether or not SyncNtlmPasswords is enabled or disabled.
  /// [syncOnPremPasswords] A flag to determine whether or not SyncOnPremPasswords is enabled or disabled.
  /// [tlsV1] A flag to determine whether or not TlsV1 is enabled or disabled.
  new({
    pulumi.Input<String?>? channelBinding,
    pulumi.Input<String?>? kerberosArmoring,
    pulumi.Input<String?>? kerberosRc4Encryption,
    pulumi.Input<String?>? ldapSigning,
    pulumi.Input<String?>? ntlmV1,
    pulumi.Input<String?>? syncKerberosPasswords,
    pulumi.Input<String?>? syncNtlmPasswords,
    pulumi.Input<String?>? syncOnPremPasswords,
    pulumi.Input<String?>? tlsV1,
  }) : channelBinding = channelBinding ?? pulumi.Input.fromValue('Disabled'),
       kerberosArmoring =
           kerberosArmoring ?? pulumi.Input.fromValue('Disabled'),
       kerberosRc4Encryption =
           kerberosRc4Encryption ?? pulumi.Input.fromValue('Enabled'),
       ldapSigning = ldapSigning ?? pulumi.Input.fromValue('Disabled'),
       ntlmV1 = ntlmV1 ?? pulumi.Input.fromValue('Enabled'),
       syncKerberosPasswords =
           syncKerberosPasswords ?? pulumi.Input.fromValue('Enabled'),
       syncNtlmPasswords =
           syncNtlmPasswords ?? pulumi.Input.fromValue('Enabled'),
       syncOnPremPasswords =
           syncOnPremPasswords ?? pulumi.Input.fromValue('Enabled'),
       tlsV1 = tlsV1 ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelBinding': ?channelBinding,
      'kerberosArmoring': ?kerberosArmoring,
      'kerberosRc4Encryption': ?kerberosRc4Encryption,
      'ldapSigning': ?ldapSigning,
      'ntlmV1': ?ntlmV1,
      'syncKerberosPasswords': ?syncKerberosPasswords,
      'syncNtlmPasswords': ?syncNtlmPasswords,
      'syncOnPremPasswords': ?syncOnPremPasswords,
      'tlsV1': ?tlsV1,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelBinding: pulumi.decodeOptionalInput(
        map['channelBinding'],
        pulumi.decodeString,
      ),
      kerberosArmoring: pulumi.decodeOptionalInput(
        map['kerberosArmoring'],
        pulumi.decodeString,
      ),
      kerberosRc4Encryption: pulumi.decodeOptionalInput(
        map['kerberosRc4Encryption'],
        pulumi.decodeString,
      ),
      ldapSigning: pulumi.decodeOptionalInput(
        map['ldapSigning'],
        pulumi.decodeString,
      ),
      ntlmV1: pulumi.decodeOptionalInput(map['ntlmV1'], pulumi.decodeString),
      syncKerberosPasswords: pulumi.decodeOptionalInput(
        map['syncKerberosPasswords'],
        pulumi.decodeString,
      ),
      syncNtlmPasswords: pulumi.decodeOptionalInput(
        map['syncNtlmPasswords'],
        pulumi.decodeString,
      ),
      syncOnPremPasswords: pulumi.decodeOptionalInput(
        map['syncOnPremPasswords'],
        pulumi.decodeString,
      ),
      tlsV1: pulumi.decodeOptionalInput(map['tlsV1'], pulumi.decodeString),
    );
  }
}
