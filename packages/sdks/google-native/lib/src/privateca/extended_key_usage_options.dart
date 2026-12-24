// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KeyUsage.ExtendedKeyUsageOptions has fields that correspond to certain common OIDs that could be specified as an extended key usage value.
class const ExtendedKeyUsageOptions({
  /// Corresponds to OID 1.3.6.1.5.5.7.3.2. Officially described as "TLS WWW client authentication", though regularly used for non-WWW TLS.
  final pulumi.Input<bool?>? clientAuth,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.3. Officially described as "Signing of downloadable executable code client authentication".
  final pulumi.Input<bool?>? codeSigning,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.4. Officially described as "Email protection".
  final pulumi.Input<bool?>? emailProtection,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.9. Officially described as "Signing OCSP responses".
  final pulumi.Input<bool?>? ocspSigning,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.1. Officially described as "TLS WWW server authentication", though regularly used for non-WWW TLS.
  final pulumi.Input<bool?>? serverAuth,

  /// Corresponds to OID 1.3.6.1.5.5.7.3.8. Officially described as "Binding the hash of an object to a time".
  final pulumi.Input<bool?>? timeStamping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientAuth': ?clientAuth,
      'codeSigning': ?codeSigning,
      'emailProtection': ?emailProtection,
      'ocspSigning': ?ocspSigning,
      'serverAuth': ?serverAuth,
      'timeStamping': ?timeStamping,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientAuth: pulumi.decodeOptionalInput(
        map['clientAuth'],
        pulumi.decodeBool,
      ),
      codeSigning: pulumi.decodeOptionalInput(
        map['codeSigning'],
        pulumi.decodeBool,
      ),
      emailProtection: pulumi.decodeOptionalInput(
        map['emailProtection'],
        pulumi.decodeBool,
      ),
      ocspSigning: pulumi.decodeOptionalInput(
        map['ocspSigning'],
        pulumi.decodeBool,
      ),
      serverAuth: pulumi.decodeOptionalInput(
        map['serverAuth'],
        pulumi.decodeBool,
      ),
      timeStamping: pulumi.decodeOptionalInput(
        map['timeStamping'],
        pulumi.decodeBool,
      ),
    );
  }
}
