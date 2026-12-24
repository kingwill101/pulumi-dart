// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KeyUsage.ExtendedKeyUsageOptions has fields that correspond to certain common OIDs that could be specified as an extended key usage value.
class const ExtendedKeyUsageOptionsResponse({
  /// Corresponds to OID 1.3.6.1.5.5.7.3.2. Officially described as "TLS WWW client authentication", though regularly used for non-WWW TLS.
  required final pulumi.Input<bool> clientAuth,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.3. Officially described as "Signing of downloadable executable code client authentication".
  required final pulumi.Input<bool> codeSigning,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.4. Officially described as "Email protection".
  required final pulumi.Input<bool> emailProtection,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.9. Officially described as "Signing OCSP responses".
  required final pulumi.Input<bool> ocspSigning,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.1. Officially described as "TLS WWW server authentication", though regularly used for non-WWW TLS.
  required final pulumi.Input<bool> serverAuth,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.8. Officially described as "Binding the hash of an object to a time".
  required final pulumi.Input<bool> timeStamping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientAuth': clientAuth,
      'codeSigning': codeSigning,
      'emailProtection': emailProtection,
      'ocspSigning': ocspSigning,
      'serverAuth': serverAuth,
      'timeStamping': timeStamping,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientAuth: pulumi.decodeInput(map['clientAuth'], pulumi.decodeBool),
      codeSigning: pulumi.decodeInput(map['codeSigning'], pulumi.decodeBool),
      emailProtection: pulumi.decodeInput(
        map['emailProtection'],
        pulumi.decodeBool,
      ),
      ocspSigning: pulumi.decodeInput(map['ocspSigning'], pulumi.decodeBool),
      serverAuth: pulumi.decodeInput(map['serverAuth'], pulumi.decodeBool),
      timeStamping: pulumi.decodeInput(map['timeStamping'], pulumi.decodeBool),
    );
  }
}
