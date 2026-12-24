// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BareMetalAdminVipConfig for bare metal load balancer configurations.
class const BareMetalAdminVipConfig({
  /// The VIP which you previously set aside for the Kubernetes API of this bare metal admin cluster.
  final pulumi.Input<String?>? controlPlaneVip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'controlPlaneVip': ?controlPlaneVip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneVip: pulumi.decodeOptionalInput(
        map['controlPlaneVip'],
        pulumi.decodeString,
      ),
    );
  }
}
