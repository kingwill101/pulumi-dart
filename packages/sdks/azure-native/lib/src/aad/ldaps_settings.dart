// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Secure LDAP Settings
class LdapsSettings {
  /// A flag to determine whether or not Secure LDAP access over the internet is enabled or disabled.
  final pulumi.Input<dynamic>? externalAccess;

  /// A flag to determine whether or not Secure LDAP is enabled or disabled.
  final pulumi.Input<dynamic>? ldaps;

  /// The certificate required to configure Secure LDAP. The parameter passed here should be a base64encoded representation of the certificate pfx file.
  final pulumi.Input<String?>? pfxCertificate;

  /// The password to decrypt the provided Secure LDAP certificate pfx file.
  final pulumi.Input<String?>? pfxCertificatePassword;

  /// Creates a new [LdapsSettings].
  /// [externalAccess] A flag to determine whether or not Secure LDAP access over the internet is enabled or disabled.
  /// [ldaps] A flag to determine whether or not Secure LDAP is enabled or disabled.
  /// [pfxCertificate] The certificate required to configure Secure LDAP. The parameter passed here should be a base64encoded representation of the certificate pfx file.
  /// [pfxCertificatePassword] The password to decrypt the provided Secure LDAP certificate pfx file.
  new({
    pulumi.Input<dynamic>? externalAccess,
    pulumi.Input<dynamic>? ldaps,
    this.pfxCertificate,
    this.pfxCertificatePassword,
  }) : externalAccess = externalAccess ?? pulumi.Input.fromValue('Disabled'),
       ldaps = ldaps ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalAccess': ?externalAccess,
      'ldaps': ?ldaps,
      'pfxCertificate': ?pfxCertificate,
      'pfxCertificatePassword': ?pfxCertificatePassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalAccess: pulumi.decodeOptionalInput(
        map['externalAccess'],
        (value) => value,
      ),
      ldaps: pulumi.decodeOptionalInput(map['ldaps'], (value) => value),
      pfxCertificate: pulumi.decodeOptionalInput(
        map['pfxCertificate'],
        pulumi.decodeString,
      ),
      pfxCertificatePassword: pulumi.decodeOptionalInput(
        map['pfxCertificatePassword'],
        pulumi.decodeString,
      ),
    );
  }
}
