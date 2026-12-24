// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TlsInspectionConfigurationCertificateAuthority({
  /// ARN of the certificate.
  required final pulumi.Input<String> certificateArn,

  /// Serial number of the certificate.
  required final pulumi.Input<String> certificateSerial,

  /// Status of the certificate.
  required final pulumi.Input<String> status,

  /// Details about the certificate status, including information about certificate errors.
  required final pulumi.Input<String> statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': certificateArn,
      'certificateSerial': certificateSerial,
      'status': status,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      certificateSerial: pulumi.decodeInput(
        map['certificateSerial'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
