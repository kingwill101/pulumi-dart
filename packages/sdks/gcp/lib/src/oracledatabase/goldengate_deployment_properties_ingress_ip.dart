// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateDeploymentPropertiesIngressIp({
  /// The ingress IP.
  final pulumi.Input<String?>? ingressIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ingressIpAddress': ?ingressIpAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingressIpAddress: pulumi.decodeOptionalInput(
        map['ingressIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
