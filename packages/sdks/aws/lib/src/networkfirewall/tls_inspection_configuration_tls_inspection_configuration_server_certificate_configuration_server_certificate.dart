// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationServerCertificate({
  /// ARN of the Certificate Manager SSL/TLS server certificate that's used for inbound SSL/TLS inspection.
  final pulumi.Input<String?>? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceArn': ?resourceArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
