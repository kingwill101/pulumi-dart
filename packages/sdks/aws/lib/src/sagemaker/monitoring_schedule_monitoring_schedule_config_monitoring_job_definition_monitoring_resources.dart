// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_monitoring_resources_cluster_config.dart';

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringResources({
  /// Configuration for the cluster resources used to run the processing job. Fields are documented below.
  required final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringResourcesClusterConfig
  >
  clusterConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterConfig':
          pulumi.Input.mapInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringResourcesClusterConfig,
            Map<String, dynamic>
          >(clusterConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterConfig: pulumi.decodeObjectInput(
        map['clusterConfig'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringResourcesClusterConfig
            .fromMap,
      ),
    );
  }
}
