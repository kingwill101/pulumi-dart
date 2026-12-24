// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_config.dart';
import 'spark_history_server_config.dart';

/// Auxiliary services configuration for a Cluster.
class const AuxiliaryServicesConfig({
  /// Optional. The Hive Metastore configuration for this workload.
  final pulumi.Input<MetastoreConfig?>? metastoreConfig,

  /// Optional. The Spark History Server configuration for the workload.
  final pulumi.Input<SparkHistoryServerConfig?>? sparkHistoryServerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metastoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreConfig,
            Map<String, dynamic>
          >(metastoreConfig, (value) => value.toMap()),
      'sparkHistoryServerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SparkHistoryServerConfig,
            Map<String, dynamic>
          >(sparkHistoryServerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metastoreConfig: pulumi.decodeOptionalObjectInput(
        map['metastoreConfig'],
        MetastoreConfig.fromMap,
      ),
      sparkHistoryServerConfig: pulumi.decodeOptionalObjectInput(
        map['sparkHistoryServerConfig'],
        SparkHistoryServerConfig.fromMap,
      ),
    );
  }
}
