// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_addons_config_ray_operator_config_ray_cluster_logging_config.dart';
import 'cluster_addons_config_ray_operator_config_ray_cluster_monitoring_config.dart';

class const ClusterAddonsConfigRayOperatorConfig({
  /// Whether the Ray Operator addon is enabled.
  required final pulumi.Input<bool> enabled,

  /// The status of Ray Logging, which scrapes Ray cluster logs to Cloud Logging. Structure is documented below.
  final pulumi.Input<
    ClusterAddonsConfigRayOperatorConfigRayClusterLoggingConfig?
  >?
  rayClusterLoggingConfig,

  /// The status of Ray Cluster monitoring, which shows Ray cluster metrics in Cloud Console. Structure is documented below.
  final pulumi.Input<
    ClusterAddonsConfigRayOperatorConfigRayClusterMonitoringConfig?
  >?
  rayClusterMonitoringConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rayClusterLoggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAddonsConfigRayOperatorConfigRayClusterLoggingConfig,
            Map<String, dynamic>
          >(rayClusterLoggingConfig, (value) => value.toMap()),
      'rayClusterMonitoringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAddonsConfigRayOperatorConfigRayClusterMonitoringConfig,
            Map<String, dynamic>
          >(rayClusterMonitoringConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rayClusterLoggingConfig: pulumi.decodeOptionalObjectInput(
        map['rayClusterLoggingConfig'],
        ClusterAddonsConfigRayOperatorConfigRayClusterLoggingConfig.fromMap,
      ),
      rayClusterMonitoringConfig: pulumi.decodeOptionalObjectInput(
        map['rayClusterMonitoringConfig'],
        ClusterAddonsConfigRayOperatorConfigRayClusterMonitoringConfig.fromMap,
      ),
    );
  }
}
