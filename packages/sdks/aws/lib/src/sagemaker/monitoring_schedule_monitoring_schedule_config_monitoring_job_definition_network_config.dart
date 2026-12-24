// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_schedule_monitoring_schedule_config_monitoring_job_definition_network_config_vpc_config.dart';

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionNetworkConfig({
  /// Whether to encrypt all communications between distributed processing jobs.
  final pulumi.Input<bool?>? enableInterContainerTrafficEncryption,

  /// Whether to allow inbound and outbound network calls to and from the containers used for the processing job.
  final pulumi.Input<bool?>? enableNetworkIsolation,

  /// VPC that SageMaker jobs, hosted models, and compute resources have access to. Fields are documented below.
  final pulumi.Input<
    MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionNetworkConfigVpcConfig?
  >?
  vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInterContainerTrafficEncryption':
          ?enableInterContainerTrafficEncryption,
      'enableNetworkIsolation': ?enableNetworkIsolation,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionNetworkConfigVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInterContainerTrafficEncryption: pulumi.decodeOptionalInput(
        map['enableInterContainerTrafficEncryption'],
        pulumi.decodeBool,
      ),
      enableNetworkIsolation: pulumi.decodeOptionalInput(
        map['enableNetworkIsolation'],
        pulumi.decodeBool,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionNetworkConfigVpcConfig
            .fromMap,
      ),
    );
  }
}
