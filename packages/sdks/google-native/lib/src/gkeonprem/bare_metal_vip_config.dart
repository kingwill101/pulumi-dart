// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the VIP config for the bare metal load balancer.
class const BareMetalVipConfig({
  /// The VIP which you previously set aside for the Kubernetes API of this bare metal user cluster.
  final pulumi.Input<String?>? controlPlaneVip,

  /// The VIP which you previously set aside for ingress traffic into this bare metal user cluster.
  final pulumi.Input<String?>? ingressVip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneVip': ?controlPlaneVip,
      'ingressVip': ?ingressVip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneVip: pulumi.decodeOptionalInput(
        map['controlPlaneVip'],
        pulumi.decodeString,
      ),
      ingressVip: pulumi.decodeOptionalInput(
        map['ingressVip'],
        pulumi.decodeString,
      ),
    );
  }
}
