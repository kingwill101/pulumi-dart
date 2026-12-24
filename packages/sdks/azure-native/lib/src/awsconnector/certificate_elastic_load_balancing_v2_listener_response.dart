// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Certificate
class const CertificateElasticLoadBalancingV2ListenerResponse({
  /// The Amazon Resource Name (ARN) of the certificate.
  final pulumi.Input<String?>? certificateArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateArn': ?certificateArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
    );
  }
}
