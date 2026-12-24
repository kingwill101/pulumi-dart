// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterLoadBalancerVipConfig({
  /// The VIP which you previously set aside for the Kubernetes API of this Bare Metal Admin Cluster.
  required final pulumi.Input<String> controlPlaneVip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'controlPlaneVip': controlPlaneVip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneVip: pulumi.decodeInput(
        map['controlPlaneVip'],
        pulumi.decodeString,
      ),
    );
  }
}
