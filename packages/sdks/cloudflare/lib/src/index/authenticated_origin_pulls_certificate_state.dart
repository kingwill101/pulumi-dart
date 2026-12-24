// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthenticatedOriginPullsCertificate resources.
class const AuthenticatedOriginPullsCertificateState({
  /// The zone's leaf certificate.
  final pulumi.Input<String?>? certificate,

  /// Identifier.
  final pulumi.Input<String?>? certificateId,

  /// Indicates whether zone-level authenticated origin pulls is enabled.
  final pulumi.Input<bool?>? enabled,

  /// When the certificate from the authority expires.
  final pulumi.Input<String?>? expiresOn,

  /// The certificate authority that issued the certificate.
  final pulumi.Input<String?>? issuer,

  /// The zone's private key.
  final pulumi.Input<String?>? privateKey,

  /// The serial number on the uploaded certificate.
  final pulumi.Input<String?>? serialNumber,

  /// The type of hash used for the certificate.
  final pulumi.Input<String?>? signature,

  /// Status of the certificate activation.
  /// Available values: "initializing", "pending*deployment", "pending*deletion", "active", "deleted", "deployment*timed*out", "deletion*timed*out".
  final pulumi.Input<String?>? status,

  /// This is the time the certificate was uploaded.
  final pulumi.Input<String?>? uploadedOn,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'certificateId': ?certificateId,
      'enabled': ?enabled,
      'expiresOn': ?expiresOn,
      'issuer': ?issuer,
      'privateKey': ?privateKey,
      'serialNumber': ?serialNumber,
      'signature': ?signature,
      'status': ?status,
      'uploadedOn': ?uploadedOn,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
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
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uploadedOn: pulumi.decodeOptionalInput(
        map['uploadedOn'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
