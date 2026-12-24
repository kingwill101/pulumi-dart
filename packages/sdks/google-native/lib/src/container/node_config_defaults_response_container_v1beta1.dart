// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcfs_config_response_container_v1beta1.dart';
import 'host_maintenance_policy_response.dart';
import 'node_pool_logging_config_response_container_v1beta1.dart';

/// Subset of NodeConfig message that has defaults.
class const NodeConfigDefaultsResponseContainerV1beta1({
  /// GCFS (Google Container File System, also known as Riptide) options.
  required final pulumi.Input<GcfsConfigResponseContainerV1beta1> gcfsConfig,

  /// HostMaintenancePolicy contains the desired maintenance policy for the Google Compute Engine hosts.
  required final pulumi.Input<HostMaintenancePolicyResponse>
  hostMaintenancePolicy,

  /// Logging configuration for node pools.
  required final pulumi.Input<NodePoolLoggingConfigResponseContainerV1beta1>
  loggingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcfsConfig':
          pulumi.Input.mapInputValue<
            GcfsConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gcfsConfig, (value) => value.toMap()),
      'hostMaintenancePolicy':
          pulumi.Input.mapInputValue<
            HostMaintenancePolicyResponse,
            Map<String, dynamic>
          >(hostMaintenancePolicy, (value) => value.toMap()),
      'loggingConfig':
          pulumi.Input.mapInputValue<
            NodePoolLoggingConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcfsConfig: pulumi.decodeObjectInput(
        map['gcfsConfig'],
        GcfsConfigResponseContainerV1beta1.fromMap,
      ),
      hostMaintenancePolicy: pulumi.decodeObjectInput(
        map['hostMaintenancePolicy'],
        HostMaintenancePolicyResponse.fromMap,
      ),
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        NodePoolLoggingConfigResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
