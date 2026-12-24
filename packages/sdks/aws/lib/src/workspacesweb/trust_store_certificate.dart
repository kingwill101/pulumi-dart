// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrustStoreCertificate({
  /// Certificate body in PEM format.
  required final pulumi.Input<String> body,

  /// Certificate issuer.
  final pulumi.Input<String?>? issuer,

  /// Date and time when the certificate expires in RFC3339 format.
  final pulumi.Input<String?>? notValidAfter,

  /// Date and time when the certificate becomes valid in RFC3339 format.
  final pulumi.Input<String?>? notValidBefore,

  /// Certificate subject.
  final pulumi.Input<String?>? subject,

  /// Certificate thumbprint.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': body,
      'issuer': ?issuer,
      'notValidAfter': ?notValidAfter,
      'notValidBefore': ?notValidBefore,
      'subject': ?subject,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeInput(map['body'], pulumi.decodeString),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      notValidAfter: pulumi.decodeOptionalInput(
        map['notValidAfter'],
        pulumi.decodeString,
      ),
      notValidBefore: pulumi.decodeOptionalInput(
        map['notValidBefore'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
