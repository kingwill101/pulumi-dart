// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'env_var.dart';
import 'job_resource_requests.dart';

/// Job's execution template, containing configuration for an execution
class const JobExecutionTemplate({
  /// Arguments for the Job execution.
  final pulumi.Input<List<String>?>? args,

  /// Environment variables of Job execution
  final pulumi.Input<List<EnvVar>?>? environmentVariables,

  /// The requested resource quantity for required CPU and Memory.
  final pulumi.Input<JobResourceRequests?>? resourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvVar>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) => pulumi.Input.encodeList<EnvVar, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'resourceRequests':
          ?pulumi.Input.mapOptionalInputValue<
            JobResourceRequests,
            Map<String, dynamic>
          >(resourceRequests, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(value, EnvVar.fromMap),
      ),
      resourceRequests: pulumi.decodeOptionalObjectInput(
        map['resourceRequests'],
        JobResourceRequests.fromMap,
      ),
    );
  }
}
