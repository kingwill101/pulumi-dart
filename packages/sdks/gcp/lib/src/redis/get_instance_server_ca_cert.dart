// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceServerCaCert({
  /// The certificate data in PEM format.
  required final pulumi.Input<String> cert,

  /// The time when the certificate was created.
  required final pulumi.Input<String> createTime,

  /// The time when the certificate expires.
  required final pulumi.Input<String> expireTime,

  /// Serial number, as extracted from the certificate.
  required final pulumi.Input<String> serialNumber,

  /// Sha1 Fingerprint of the certificate.
  required final pulumi.Input<String> sha1Fingerprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': cert,
      'createTime': createTime,
      'expireTime': expireTime,
      'serialNumber': serialNumber,
      'sha1Fingerprint': sha1Fingerprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeInput(map['cert'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      expireTime: pulumi.decodeInput(map['expireTime'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      sha1Fingerprint: pulumi.decodeInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}
