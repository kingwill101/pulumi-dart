// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMtlsCertificate.
class const GetMtlsCertificateResult({
  /// Identifier.
  final String? accountId,

  /// Indicates whether the certificate is a CA or leaf certificate.
  final bool? ca,

  /// The uploaded root CA certificate.
  final String? certificates,

  /// When the certificate expires.
  final String? expiresOn,

  /// Identifier.
  final String? id,

  /// The certificate authority that issued the certificate.
  final String? issuer,

  /// Identifier.
  final String? mtlsCertificateId,

  /// Optional unique name for the certificate. Only used for human readability.
  final String? name,

  /// The certificate serial number.
  final String? serialNumber,

  /// The type of hash used for the certificate.
  final String? signature,

  /// This is the time the certificate was uploaded.
  final String? uploadedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'ca': ?ca,
      'certificates': ?certificates,
      'expiresOn': ?expiresOn,
      'id': ?id,
      'issuer': ?issuer,
      'mtlsCertificateId': ?mtlsCertificateId,
      'name': ?name,
      'serialNumber': ?serialNumber,
      'signature': ?signature,
      'uploadedOn': ?uploadedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      ca: pulumi.decodeOptional(map['ca'], pulumi.decodeBool),
      certificates: pulumi.decodeOptional(
        map['certificates'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      mtlsCertificateId: pulumi.decodeOptional(
        map['mtlsCertificateId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptional(map['signature'], pulumi.decodeString),
      uploadedOn: pulumi.decodeOptional(map['uploadedOn'], pulumi.decodeString),
    );
  }
}
