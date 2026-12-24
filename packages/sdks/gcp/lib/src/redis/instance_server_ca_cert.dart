// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceServerCaCert({
  /// (Output)
  /// The certificate data in PEM format.
  final pulumi.Input<String?>? cert,

  /// (Output)
  /// The time when the certificate was created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// The time when the certificate expires.
  final pulumi.Input<String?>? expireTime,

  /// (Output)
  /// Serial number, as extracted from the certificate.
  final pulumi.Input<String?>? serialNumber,

  /// (Output)
  /// Sha1 Fingerprint of the certificate.
  final pulumi.Input<String?>? sha1Fingerprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': ?cert,
      'createTime': ?createTime,
      'expireTime': ?expireTime,
      'serialNumber': ?serialNumber,
      'sha1Fingerprint': ?sha1Fingerprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeOptionalInput(map['cert'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      sha1Fingerprint: pulumi.decodeOptionalInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}
