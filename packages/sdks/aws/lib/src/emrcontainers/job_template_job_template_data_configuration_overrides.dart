// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_job_template_data_configuration_overrides_application_configuration.dart';
import 'job_template_job_template_data_configuration_overrides_monitoring_configuration.dart';

class const JobTemplateJobTemplateDataConfigurationOverrides({
  /// The configurations for the application running by the job run.
  final pulumi.Input<
    List<
      JobTemplateJobTemplateDataConfigurationOverridesApplicationConfiguration
    >?
  >?
  applicationConfigurations,

  /// The configurations for monitoring.
  final pulumi.Input<
    JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfiguration?
  >?
  monitoringConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              JobTemplateJobTemplateDataConfigurationOverridesApplicationConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            applicationConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateJobTemplateDataConfigurationOverridesApplicationConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monitoringConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfiguration,
            Map<String, dynamic>
          >(monitoringConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConfigurations: pulumi.decodeOptionalInput(
        map['applicationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateJobTemplateDataConfigurationOverridesApplicationConfiguration
              .fromMap,
        ),
      ),
      monitoringConfiguration: pulumi.decodeOptionalObjectInput(
        map['monitoringConfiguration'],
        JobTemplateJobTemplateDataConfigurationOverridesMonitoringConfiguration
            .fromMap,
      ),
    );
  }
}
