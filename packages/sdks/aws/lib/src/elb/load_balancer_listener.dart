// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerListener({
  /// The port on the instance to route to
  required final pulumi.Input<int> instancePort,

  /// The protocol to use to the instance. Valid
  /// values are `HTTP`, `HTTPS`, `TCP`, or `SSL`
  required final pulumi.Input<String> instanceProtocol,

  /// The port to listen on for the load balancer
  required final pulumi.Input<int> lbPort,

  /// The protocol to listen on. Valid values are `HTTP`,
  /// `HTTPS`, `TCP`, or `SSL`
  required final pulumi.Input<String> lbProtocol,

  /// The ARN of an SSL certificate you have
  /// uploaded to AWS IAM. **Note ECDSA-specific restrictions below.  Only valid when `lbProtocol` is either HTTPS or SSL**
  final pulumi.Input<String?>? sslCertificateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePort': instancePort,
      'instanceProtocol': instanceProtocol,
      'lbPort': lbPort,
      'lbProtocol': lbProtocol,
      'sslCertificateId': ?sslCertificateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancePort: pulumi.decodeInput(map['instancePort'], pulumi.decodeInt),
      instanceProtocol: pulumi.decodeInput(
        map['instanceProtocol'],
        pulumi.decodeString,
      ),
      lbPort: pulumi.decodeInput(map['lbPort'], pulumi.decodeInt),
      lbProtocol: pulumi.decodeInput(map['lbProtocol'], pulumi.decodeString),
      sslCertificateId: pulumi.decodeOptionalInput(
        map['sslCertificateId'],
        pulumi.decodeString,
      ),
    );
  }
}
