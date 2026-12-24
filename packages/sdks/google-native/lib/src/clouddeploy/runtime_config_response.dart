// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_config_response.dart';
import 'kubernetes_config_response.dart';

/// RuntimeConfig contains the runtime specific configurations for a deployment strategy.
class const RuntimeConfigResponse({
  /// Cloud Run runtime configuration.
  required final pulumi.Input<CloudRunConfigResponse> cloudRun,

  /// Kubernetes runtime configuration.
  required final pulumi.Input<KubernetesConfigResponse> kubernetes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRun':
          pulumi.Input.mapInputValue<
            CloudRunConfigResponse,
            Map<String, dynamic>
          >(cloudRun, (value) => value.toMap()),
      'kubernetes':
          pulumi.Input.mapInputValue<
            KubernetesConfigResponse,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRun: pulumi.decodeObjectInput(
        map['cloudRun'],
        CloudRunConfigResponse.fromMap,
      ),
      kubernetes: pulumi.decodeObjectInput(
        map['kubernetes'],
        KubernetesConfigResponse.fromMap,
      ),
    );
  }
}
