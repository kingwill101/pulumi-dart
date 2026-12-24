// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/load_balancer_status.dart';

/// IngressStatus describe the current state of the Ingress.
class const IngressStatusNetworkingK8sIoV1beta1({
  /// LoadBalancer contains the current status of the load-balancer.
  final pulumi.Input<LoadBalancerStatus?>? loadBalancer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerStatus,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        LoadBalancerStatus.fromMap,
      ),
    );
  }
}
