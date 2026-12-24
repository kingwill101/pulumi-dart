// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for the Cloud Run feature.
class const CloudRunConfigResponseContainerV1beta1({
  /// Whether Cloud Run addon is enabled for this cluster.
  required final pulumi.Input<bool> disabled,

  /// Which load balancer type is installed for Cloud Run.
  required final pulumi.Input<String> loadBalancerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': disabled,
      'loadBalancerType': loadBalancerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      loadBalancerType: pulumi.decodeInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
    );
  }
}
