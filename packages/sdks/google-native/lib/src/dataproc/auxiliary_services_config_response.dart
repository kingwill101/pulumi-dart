// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_config_response.dart';
import 'spark_history_server_config_response.dart';

/// Auxiliary services configuration for a Cluster.
class const AuxiliaryServicesConfigResponse({
  /// Optional. The Hive Metastore configuration for this workload.
  required final pulumi.Input<MetastoreConfigResponse> metastoreConfig,

  /// Optional. The Spark History Server configuration for the workload.
  required final pulumi.Input<SparkHistoryServerConfigResponse>
  sparkHistoryServerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metastoreConfig':
          pulumi.Input.mapInputValue<
            MetastoreConfigResponse,
            Map<String, dynamic>
          >(metastoreConfig, (value) => value.toMap()),
      'sparkHistoryServerConfig':
          pulumi.Input.mapInputValue<
            SparkHistoryServerConfigResponse,
            Map<String, dynamic>
          >(sparkHistoryServerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metastoreConfig: pulumi.decodeObjectInput(
        map['metastoreConfig'],
        MetastoreConfigResponse.fromMap,
      ),
      sparkHistoryServerConfig: pulumi.decodeObjectInput(
        map['sparkHistoryServerConfig'],
        SparkHistoryServerConfigResponse.fromMap,
      ),
    );
  }
}
