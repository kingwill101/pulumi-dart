// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_execution_template_response.dart';
import 'managed_component_reference_response.dart';
import 'manual_job_trigger_config_response.dart';

/// Job resource properties payload
class const JobResourcePropertiesResponse({
  /// Referenced managed components collection
  final pulumi.Input<List<ManagedComponentReferenceResponse>?>?
  managedComponentReferences,

  /// Provisioning state of the Job
  required final pulumi.Input<String> provisioningState,

  /// Uploaded source information of the Job.
  final pulumi.Input<dynamic>? source,

  /// The template which is applied for all executions of the Job.
  final pulumi.Input<JobExecutionTemplateResponse?>? template,

  /// The Job trigger related configuration.
  final pulumi.Input<ManualJobTriggerConfigResponse?>? triggerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedComponentReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedComponentReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            managedComponentReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedComponentReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'source': ?source,
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            JobExecutionTemplateResponse,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'triggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManualJobTriggerConfigResponse,
            Map<String, dynamic>
          >(triggerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedComponentReferences: pulumi.decodeOptionalInput(
        map['managedComponentReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedComponentReferenceResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        JobExecutionTemplateResponse.fromMap,
      ),
      triggerConfig: pulumi.decodeOptionalObjectInput(
        map['triggerConfig'],
        ManualJobTriggerConfigResponse.fromMap,
      ),
    );
  }
}
