// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualGatewaySpecListenerTlsCertificateAcm({
  /// ARN for the certificate.
  required final pulumi.Input<String> certificateArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateArn': certificateArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
    );
  }
}
