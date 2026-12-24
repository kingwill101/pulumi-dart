// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_job_template_data_configuration_overrides.dart';
import 'job_template_job_template_data_job_driver.dart';

class const JobTemplateJobTemplateData({
  /// The configuration settings that are used to override defaults configuration.
  final pulumi.Input<JobTemplateJobTemplateDataConfigurationOverrides?>?
  configurationOverrides,

  /// The execution role ARN of the job run.
  required final pulumi.Input<String> executionRoleArn,

  /// Specify the driver that the job runs on. Exactly one of the two available job drivers is required, either sparkSqlJobDriver or sparkSubmitJobDriver.
  required final pulumi.Input<JobTemplateJobTemplateDataJobDriver> jobDriver,

  /// The tags assigned to jobs started using the job template.
  final pulumi.Input<Map<String, String>?>? jobTags,

  /// The release version of Amazon EMR.
  required final pulumi.Input<String> releaseLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateJobTemplateDataConfigurationOverrides,
            Map<String, dynamic>
          >(configurationOverrides, (value) => value.toMap()),
      'executionRoleArn': executionRoleArn,
      'jobDriver':
          pulumi.Input.mapInputValue<
            JobTemplateJobTemplateDataJobDriver,
            Map<String, dynamic>
          >(jobDriver, (value) => value.toMap()),
      'jobTags': ?jobTags,
      'releaseLabel': releaseLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationOverrides: pulumi.decodeOptionalObjectInput(
        map['configurationOverrides'],
        JobTemplateJobTemplateDataConfigurationOverrides.fromMap,
      ),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      jobDriver: pulumi.decodeObjectInput(
        map['jobDriver'],
        JobTemplateJobTemplateDataJobDriver.fromMap,
      ),
      jobTags: pulumi.decodeOptionalInput(
        map['jobTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      releaseLabel: pulumi.decodeInput(
        map['releaseLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
