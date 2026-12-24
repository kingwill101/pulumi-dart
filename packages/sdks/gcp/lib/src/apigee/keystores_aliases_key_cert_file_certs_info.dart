// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeystoresAliasesKeyCertFileCertsInfo({
  /// (Output)
  /// X.509 basic constraints extension.
  required final pulumi.Input<String> basicConstraints,

  /// (Output)
  /// X.509 notAfter validity period in milliseconds since epoch.
  required final pulumi.Input<String> expiryDate,

  /// (Output)
  /// Flag that specifies whether the certificate is valid.
  /// Flag is set to Yes if the certificate is valid, No if expired, or Not yet if not yet valid.
  required final pulumi.Input<String> isValid,

  /// (Output)
  /// X.509 issuer.
  required final pulumi.Input<String> issuer,

  /// (Output)
  /// Public key component of the X.509 subject public key info.
  required final pulumi.Input<String> publicKey,

  /// (Output)
  /// X.509 serial number.
  required final pulumi.Input<String> serialNumber,

  /// (Output)
  /// X.509 signatureAlgorithm.
  required final pulumi.Input<String> sigAlgName,

  /// (Output)
  /// X.509 subject.
  required final pulumi.Input<String> subject,

  /// (Output)
  /// X.509 subject alternative names (SANs) extension.
  required final pulumi.Input<List<String>> subjectAlternativeNames,

  /// (Output)
  /// X.509 notBefore validity period in milliseconds since epoch.
  required final pulumi.Input<String> validFrom,

  /// (Output)
  /// X.509 version.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicConstraints': basicConstraints,
      'expiryDate': expiryDate,
      'isValid': isValid,
      'issuer': issuer,
      'publicKey': publicKey,
      'serialNumber': serialNumber,
      'sigAlgName': sigAlgName,
      'subject': subject,
      'subjectAlternativeNames': subjectAlternativeNames,
      'validFrom': validFrom,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicConstraints: pulumi.decodeInput(
        map['basicConstraints'],
        pulumi.decodeString,
      ),
      expiryDate: pulumi.decodeInput(map['expiryDate'], pulumi.decodeString),
      isValid: pulumi.decodeInput(map['isValid'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      sigAlgName: pulumi.decodeInput(map['sigAlgName'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validFrom: pulumi.decodeInput(map['validFrom'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
