// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'session_template_environment_config_peripherals_config_spark_history_server_config.dart';

class const SessionTemplateEnvironmentConfigPeripheralsConfig({
  /// Resource name of an existing Dataproc Metastore service.
  final pulumi.Input<String?>? metastoreService,

  /// The Spark History Server configuration for the workload.
  /// Structure is documented below.
  final pulumi.Input<
    SessionTemplateEnvironmentConfigPeripheralsConfigSparkHistoryServerConfig?
  >?
  sparkHistoryServerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metastoreService': ?metastoreService,
      'sparkHistoryServerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SessionTemplateEnvironmentConfigPeripheralsConfigSparkHistoryServerConfig,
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
        SessionTemplateEnvironmentConfigPeripheralsConfigSparkHistoryServerConfig
            .fromMap,
      ),
    );
  }
}
