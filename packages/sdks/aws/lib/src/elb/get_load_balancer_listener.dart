// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerListener({
  required final pulumi.Input<int> instancePort,
  required final pulumi.Input<String> instanceProtocol,
  required final pulumi.Input<int> lbPort,
  required final pulumi.Input<String> lbProtocol,
  required final pulumi.Input<String> sslCertificateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePort': instancePort,
      'instanceProtocol': instanceProtocol,
      'lbPort': lbPort,
      'lbProtocol': lbProtocol,
      'sslCertificateId': sslCertificateId,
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
      sslCertificateId: pulumi.decodeInput(
        map['sslCertificateId'],
        pulumi.decodeString,
      ),
    );
  }
}
