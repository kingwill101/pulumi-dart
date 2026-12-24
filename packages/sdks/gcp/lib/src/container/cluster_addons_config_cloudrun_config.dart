// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterAddonsConfigCloudrunConfig({
  /// The status of the CloudRun addon. It is disabled by default. Set `disabled=false` to enable.
  required final pulumi.Input<bool> disabled,

  /// The load balancer type of CloudRun ingress service. It is external load balancer by default.
  /// Set `load_balancer_type=LOAD_BALANCER_TYPE_INTERNAL` to configure it as internal load balancer.
  final pulumi.Input<String?>? loadBalancerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': disabled,
      'loadBalancerType': ?loadBalancerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      loadBalancerType: pulumi.decodeOptionalInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
    );
  }
}
