// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cni_config_response.dart';
import 'load_balancer_config_response.dart';

/// Kubernetes role network resource
class const KubernetesRoleNetworkResponse({
  /// Cni configuration
  required final pulumi.Input<CniConfigResponse> cniConfig,

  /// Load balancer configuration
  required final pulumi.Input<LoadBalancerConfigResponse> loadBalancerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cniConfig':
          pulumi.Input.mapInputValue<CniConfigResponse, Map<String, dynamic>>(
            cniConfig,
            (value) => value.toMap(),
          ),
      'loadBalancerConfig':
          pulumi.Input.mapInputValue<
            LoadBalancerConfigResponse,
            Map<String, dynamic>
          >(loadBalancerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cniConfig: pulumi.decodeObjectInput(
        map['cniConfig'],
        CniConfigResponse.fromMap,
      ),
      loadBalancerConfig: pulumi.decodeObjectInput(
        map['loadBalancerConfig'],
        LoadBalancerConfigResponse.fromMap,
      ),
    );
  }
}
