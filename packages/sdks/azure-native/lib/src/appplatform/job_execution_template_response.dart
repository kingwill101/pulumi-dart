// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'env_var_response.dart';
import 'job_resource_requests_response.dart';

/// Job's execution template, containing configuration for an execution
class const JobExecutionTemplateResponse({
  /// Arguments for the Job execution.
  final pulumi.Input<List<String>?>? args,

  /// Environment variables of Job execution
  final pulumi.Input<List<EnvVarResponse>?>? environmentVariables,

  /// The requested resource quantity for required CPU and Memory.
  final pulumi.Input<JobResourceRequestsResponse?>? resourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvVarResponse>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<EnvVarResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceRequests':
          ?pulumi.Input.mapOptionalInputValue<
            JobResourceRequestsResponse,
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
        (value) => pulumi.decodeObjectList(value, EnvVarResponse.fromMap),
      ),
      resourceRequests: pulumi.decodeOptionalObjectInput(
        map['resourceRequests'],
        JobResourceRequestsResponse.fromMap,
      ),
    );
  }
}
