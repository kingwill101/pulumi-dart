// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_history_server_config_response.dart';

/// Auxiliary services configuration for a workload.
class const PeripheralsConfigResponse({
  /// Optional. Resource name of an existing Dataproc Metastore service.Example: projects/[project_id]/locations/[region]/services/[service_id]
  required final pulumi.Input<String> metastoreService,

  /// Optional. The Spark History Server configuration for the workload.
  required final pulumi.Input<SparkHistoryServerConfigResponse>
  sparkHistoryServerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metastoreService': metastoreService,
      'sparkHistoryServerConfig':
          pulumi.Input.mapInputValue<
            SparkHistoryServerConfigResponse,
            Map<String, dynamic>
          >(sparkHistoryServerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metastoreService: pulumi.decodeInput(
        map['metastoreService'],
        pulumi.decodeString,
      ),
      sparkHistoryServerConfig: pulumi.decodeObjectInput(
        map['sparkHistoryServerConfig'],
        SparkHistoryServerConfigResponse.fromMap,
      ),
    );
  }
}
