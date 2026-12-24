// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_config_load_balancer_type_container_v1beta1.dart';

/// Configuration options for the Cloud Run feature.
class const CloudRunConfigContainerV1beta1({
  /// Whether Cloud Run addon is enabled for this cluster.
  final pulumi.Input<bool?>? disabled,

  /// Which load balancer type is installed for Cloud Run.
  final pulumi.Input<CloudRunConfigLoadBalancerTypeContainerV1beta1?>?
  loadBalancerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'loadBalancerType':
          ?pulumi.Input.mapOptionalInputValue<
            CloudRunConfigLoadBalancerTypeContainerV1beta1,
            String
          >(loadBalancerType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      loadBalancerType: pulumi.decodeEnumOptionalInput(
        map['loadBalancerType'],
        CloudRunConfigLoadBalancerTypeContainerV1beta1.fromValue,
      ),
    );
  }
}
