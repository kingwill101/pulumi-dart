// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeystoresAliasesSelfSignedCertCertsInfoCertInfo({
  /// (Output)
  /// X.509 basic constraints extension.
  final pulumi.Input<String?>? basicConstraints,

  /// (Output)
  /// X.509 notAfter validity period in milliseconds since epoch.
  final pulumi.Input<String?>? expiryDate,

  /// (Output)
  /// Flag that specifies whether the certificate is valid.
  /// Flag is set to Yes if the certificate is valid, No if expired, or Not yet if not yet valid.
  final pulumi.Input<String?>? isValid,

  /// (Output)
  /// X.509 issuer.
  final pulumi.Input<String?>? issuer,

  /// (Output)
  /// Public key component of the X.509 subject public key info.
  final pulumi.Input<String?>? publicKey,

  /// (Output)
  /// X.509 serial number.
  final pulumi.Input<String?>? serialNumber,

  /// (Output)
  /// X.509 signatureAlgorithm.
  final pulumi.Input<String?>? sigAlgName,

  /// Subject details.
  /// Structure is documented below.
  final pulumi.Input<String?>? subject,

  /// (Output)
  /// X.509 subject alternative names (SANs) extension.
  final pulumi.Input<List<String>?>? subjectAlternativeNames,

  /// (Output)
  /// X.509 notBefore validity period in milliseconds since epoch.
  final pulumi.Input<String?>? validFrom,

  /// (Output)
  /// X.509 version.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicConstraints': ?basicConstraints,
      'expiryDate': ?expiryDate,
      'isValid': ?isValid,
      'issuer': ?issuer,
      'publicKey': ?publicKey,
      'serialNumber': ?serialNumber,
      'sigAlgName': ?sigAlgName,
      'subject': ?subject,
      'subjectAlternativeNames': ?subjectAlternativeNames,
      'validFrom': ?validFrom,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicConstraints: pulumi.decodeOptionalInput(
        map['basicConstraints'],
        pulumi.decodeString,
      ),
      expiryDate: pulumi.decodeOptionalInput(
        map['expiryDate'],
        pulumi.decodeString,
      ),
      isValid: pulumi.decodeOptionalInput(map['isValid'], pulumi.decodeString),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      sigAlgName: pulumi.decodeOptionalInput(
        map['sigAlgName'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      subjectAlternativeNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validFrom: pulumi.decodeOptionalInput(
        map['validFrom'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
