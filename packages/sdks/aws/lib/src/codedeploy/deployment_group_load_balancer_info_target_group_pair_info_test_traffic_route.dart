// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentGroupLoadBalancerInfoTargetGroupPairInfoTestTrafficRoute({
  /// List of ARNs of the load balancer listeners.
  required final pulumi.Input<List<String>> listenerArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'listenerArns': listenerArns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listenerArns: pulumi.decodeInput(
        map['listenerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
