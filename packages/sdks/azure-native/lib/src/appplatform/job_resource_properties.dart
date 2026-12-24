// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_execution_template.dart';
import 'managed_component_reference.dart';
import 'manual_job_trigger_config.dart';

/// Job resource properties payload
class const JobResourceProperties({
  /// Referenced managed components collection
  final pulumi.Input<List<ManagedComponentReference>?>?
  managedComponentReferences,

  /// Uploaded source information of the Job.
  final pulumi.Input<dynamic>? source,

  /// The template which is applied for all executions of the Job.
  final pulumi.Input<JobExecutionTemplate?>? template,

  /// The Job trigger related configuration.
  final pulumi.Input<ManualJobTriggerConfig?>? triggerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedComponentReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedComponentReference>,
            List<Map<String, dynamic>>
          >(
            managedComponentReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedComponentReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'source': ?source,
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            JobExecutionTemplate,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'triggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManualJobTriggerConfig,
            Map<String, dynamic>
          >(triggerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedComponentReferences: pulumi.decodeOptionalInput(
        map['managedComponentReferences'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedComponentReference.fromMap),
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        JobExecutionTemplate.fromMap,
      ),
      triggerConfig: pulumi.decodeOptionalObjectInput(
        map['triggerConfig'],
        ManualJobTriggerConfig.fromMap,
      ),
    );
  }
}
