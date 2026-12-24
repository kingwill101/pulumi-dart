// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMtlsCertificatesResult({
  /// Indicates whether the certificate is a CA or leaf certificate.
  required final pulumi.Input<bool> ca,

  /// The uploaded root CA certificate.
  required final pulumi.Input<String> certificates,

  /// When the certificate expires.
  required final pulumi.Input<String> expiresOn,

  /// Identifier.
  required final pulumi.Input<String> id,

  /// The certificate authority that issued the certificate.
  required final pulumi.Input<String> issuer,

  /// Optional unique name for the certificate. Only used for human readability.
  required final pulumi.Input<String> name,

  /// The certificate serial number.
  required final pulumi.Input<String> serialNumber,

  /// The type of hash used for the certificate.
  required final pulumi.Input<String> signature,

  /// This is the time the certificate was uploaded.
  required final pulumi.Input<String> uploadedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ca': ca,
      'certificates': certificates,
      'expiresOn': expiresOn,
      'id': id,
      'issuer': issuer,
      'name': name,
      'serialNumber': serialNumber,
      'signature': signature,
      'uploadedOn': uploadedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ca: pulumi.decodeInput(map['ca'], pulumi.decodeBool),
      certificates: pulumi.decodeInput(
        map['certificates'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signature: pulumi.decodeInput(map['signature'], pulumi.decodeString),
      uploadedOn: pulumi.decodeInput(map['uploadedOn'], pulumi.decodeString),
    );
  }
}
