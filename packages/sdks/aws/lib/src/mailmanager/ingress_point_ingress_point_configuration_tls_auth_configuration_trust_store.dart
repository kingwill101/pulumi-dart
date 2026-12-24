// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IngressPointIngressPointConfigurationTlsAuthConfigurationTrustStore({
  /// PEM-encoded certificate authority (CA) content used to validate client certificates.
  required final pulumi.Input<String> caContent,

  /// PEM-encoded certificate revocation list (CRL) content used to check whether client certificates have been revoked.
  final pulumi.Input<String?>? crlContent,

  /// ARN of the AWS KMS key used to decrypt the CRL content.
  final pulumi.Input<String?>? kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caContent': caContent,
      'crlContent': ?crlContent,
      'kmsKeyArn': ?kmsKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caContent: pulumi.decodeInput(map['caContent'], pulumi.decodeString),
      crlContent: pulumi.decodeOptionalInput(
        map['crlContent'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
