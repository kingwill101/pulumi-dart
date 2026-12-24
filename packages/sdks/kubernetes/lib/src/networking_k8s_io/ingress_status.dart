// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_load_balancer_status.dart';

/// IngressStatus describe the current state of the Ingress.
class const IngressStatus({
  /// loadBalancer contains the current status of the load-balancer.
  final pulumi.Input<IngressLoadBalancerStatus?>? loadBalancer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            IngressLoadBalancerStatus,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        IngressLoadBalancerStatus.fromMap,
      ),
    );
  }
}
