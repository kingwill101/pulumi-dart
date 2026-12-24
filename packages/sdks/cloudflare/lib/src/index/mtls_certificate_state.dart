// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MtlsCertificate resources.
class const MtlsCertificateState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Indicates whether the certificate is a CA or leaf certificate.
  final pulumi.Input<bool?>? ca,

  /// The uploaded root CA certificate or certificate chain. Certificates must be provided in PEM format with the certificate matching the privateKey first in the chain.
  final pulumi.Input<String?>? certificates,

  /// When the certificate expires.
  final pulumi.Input<String?>? expiresOn,

  /// The certificate authority that issued the certificate.
  final pulumi.Input<String?>? issuer,

  /// Optional unique name for the certificate. Only used for human readability.
  final pulumi.Input<String?>? name,

  /// The private key for the certificate. This field is only needed for specific use cases such as using a custom certificate with Zero Trust's block page.
  final pulumi.Input<String?>? privateKey,

  /// The certificate serial number.
  final pulumi.Input<String?>? serialNumber,

  /// The type of hash used for the certificate.
  final pulumi.Input<String?>? signature,

  /// This is the time the certificate was updated.
  final pulumi.Input<String?>? updatedAt,

  /// This is the time the certificate was uploaded.
  final pulumi.Input<String?>? uploadedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'ca': ?ca,
      'certificates': ?certificates,
      'expiresOn': ?expiresOn,
      'issuer': ?issuer,
      'name': ?name,
      'privateKey': ?privateKey,
      'serialNumber': ?serialNumber,
      'signature': ?signature,
      'updatedAt': ?updatedAt,
      'uploadedOn': ?uploadedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      ca: pulumi.decodeOptionalInput(map['ca'], pulumi.decodeBool),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeOptionalInput(
        map['signature'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uploadedOn: pulumi.decodeOptionalInput(
        map['uploadedOn'],
        pulumi.decodeString,
      ),
    );
  }
}
