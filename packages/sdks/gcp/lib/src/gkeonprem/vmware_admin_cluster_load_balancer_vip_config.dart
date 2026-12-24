// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareAdminClusterLoadBalancerVipConfig({
  /// The VIP to configure the load balancer for add-ons.
  ///
  /// &lt;a name="nestedLoadBalancerF5Config"&gt;&lt;/a&gt;The `f5Config` block supports:
  final pulumi.Input<String?>? addonsVip,

  /// The VIP which you previously set aside for the Kubernetes
  /// API of this VMware Admin Cluster.
  required final pulumi.Input<String> controlPlaneVip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonsVip': ?addonsVip,
      'controlPlaneVip': controlPlaneVip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonsVip: pulumi.decodeOptionalInput(
        map['addonsVip'],
        pulumi.decodeString,
      ),
      controlPlaneVip: pulumi.decodeInput(
        map['controlPlaneVip'],
        pulumi.decodeString,
      ),
    );
  }
}
