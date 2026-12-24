// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_virtual_cluster_config_auxiliary_services_config_metastore_config.dart';
import 'cluster_virtual_cluster_config_auxiliary_services_config_spark_history_server_config.dart';

class const ClusterVirtualClusterConfigAuxiliaryServicesConfig({
  /// The Hive Metastore configuration for this workload.
  final pulumi.Input<
    ClusterVirtualClusterConfigAuxiliaryServicesConfigMetastoreConfig?
  >?
  metastoreConfig,

  /// The Spark History Server configuration for the workload.
  final pulumi.Input<
    ClusterVirtualClusterConfigAuxiliaryServicesConfigSparkHistoryServerConfig?
  >?
  sparkHistoryServerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metastoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVirtualClusterConfigAuxiliaryServicesConfigMetastoreConfig,
            Map<String, dynamic>
          >(metastoreConfig, (value) => value.toMap()),
      'sparkHistoryServerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVirtualClusterConfigAuxiliaryServicesConfigSparkHistoryServerConfig,
            Map<String, dynamic>
          >(sparkHistoryServerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metastoreConfig: pulumi.decodeOptionalObjectInput(
        map['metastoreConfig'],
        ClusterVirtualClusterConfigAuxiliaryServicesConfigMetastoreConfig
            .fromMap,
      ),
      sparkHistoryServerConfig: pulumi.decodeOptionalObjectInput(
        map['sparkHistoryServerConfig'],
        ClusterVirtualClusterConfigAuxiliaryServicesConfigSparkHistoryServerConfig
            .fromMap,
      ),
    );
  }
}
