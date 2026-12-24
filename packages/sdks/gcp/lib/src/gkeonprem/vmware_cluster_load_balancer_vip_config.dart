// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VMwareClusterLoadBalancerVipConfig({
  /// The VIP which you previously set aside for the Kubernetes API of this cluster.
  final pulumi.Input<String?>? controlPlaneVip,

  /// The VIP which you previously set aside for ingress traffic into this cluster.
  ///
  /// &lt;a name="nestedLoadBalancerF5Config"&gt;&lt;/a&gt;The `f5Config` block supports:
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
