// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_history_server_config.dart';

/// Auxiliary services configuration for a workload.
class const PeripheralsConfig({
  /// Optional. Resource name of an existing Dataproc Metastore service.Example: projects/[project_id]/locations/[region]/services/[service_id]
  final pulumi.Input<String?>? metastoreService,

  /// Optional. The Spark History Server configuration for the workload.
  final pulumi.Input<SparkHistoryServerConfig?>? sparkHistoryServerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metastoreService': ?metastoreService,
      'sparkHistoryServerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SparkHistoryServerConfig,
            Map<String, dynamic>
          >(sparkHistoryServerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metastoreService: pulumi.decodeOptionalInput(
        map['metastoreService'],
        pulumi.decodeString,
      ),
      sparkHistoryServerConfig: pulumi.decodeOptionalObjectInput(
        map['sparkHistoryServerConfig'],
        SparkHistoryServerConfig.fromMap,
      ),
    );
  }
}
