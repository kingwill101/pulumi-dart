// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/load_balancer_status_patch.dart';

/// IngressStatus describe the current state of the Ingress.
class const IngressStatusPatchNetworkingK8sIoV1beta1({
  /// LoadBalancer contains the current status of the load-balancer.
  final pulumi.Input<LoadBalancerStatusPatch?>? loadBalancer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerStatusPatch,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        LoadBalancerStatusPatch.fromMap,
      ),
    );
  }
}
