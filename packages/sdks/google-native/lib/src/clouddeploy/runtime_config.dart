// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_config.dart';
import 'kubernetes_config.dart';

/// RuntimeConfig contains the runtime specific configurations for a deployment strategy.
class const RuntimeConfig({
  /// Cloud Run runtime configuration.
  final pulumi.Input<CloudRunConfig?>? cloudRun,

  /// Kubernetes runtime configuration.
  final pulumi.Input<KubernetesConfig?>? kubernetes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRun':
          ?pulumi.Input.mapOptionalInputValue<
            CloudRunConfig,
            Map<String, dynamic>
          >(cloudRun, (value) => value.toMap()),
      'kubernetes':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesConfig,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRun: pulumi.decodeOptionalObjectInput(
        map['cloudRun'],
        CloudRunConfig.fromMap,
      ),
      kubernetes: pulumi.decodeOptionalObjectInput(
        map['kubernetes'],
        KubernetesConfig.fromMap,
      ),
    );
  }
}
