// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceSecureLdap({
  required final pulumi.Input<String> certificateExpiry,
  required final pulumi.Input<String> certificateThumbprint,

  /// Whether secure LDAP is enabled for the managed domain.
  required final pulumi.Input<bool> enabled,

  /// Whether external access to LDAPS over the Internet, is enabled.
  required final pulumi.Input<bool> externalAccessEnabled,
  required final pulumi.Input<String> publicCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateExpiry': certificateExpiry,
      'certificateThumbprint': certificateThumbprint,
      'enabled': enabled,
      'externalAccessEnabled': externalAccessEnabled,
      'publicCertificate': publicCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateExpiry: pulumi.decodeInput(
        map['certificateExpiry'],
        pulumi.decodeString,
      ),
      certificateThumbprint: pulumi.decodeInput(
        map['certificateThumbprint'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      externalAccessEnabled: pulumi.decodeInput(
        map['externalAccessEnabled'],
        pulumi.decodeBool,
      ),
      publicCertificate: pulumi.decodeInput(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
