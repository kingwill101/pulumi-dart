// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Step of AzureStackHCI Cluster.
class const DeploymentStepResponse({
  /// Description of step.
  required final pulumi.Input<String> description,

  /// End time of step.
  required final pulumi.Input<String> endTimeUtc,

  /// List of exceptions in AzureStackHCI Cluster Deployment.
  required final pulumi.Input<List<String>> exception,

  /// FullStepIndex of step.
  required final pulumi.Input<String> fullStepIndex,

  /// Name of step.
  required final pulumi.Input<String> name,

  /// Start time of step.
  required final pulumi.Input<String> startTimeUtc,

  /// Status of step. Allowed values are 'Error', 'Success', 'InProgress'
  required final pulumi.Input<String> status,

  /// List of nested steps of AzureStackHCI Cluster Deployment.
  required final pulumi.Input<List<DeploymentStepResponse>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'endTimeUtc': endTimeUtc,
      'exception': exception,
      'fullStepIndex': fullStepIndex,
      'name': name,
      'startTimeUtc': startTimeUtc,
      'status': status,
      'steps':
          pulumi.Input.mapInputValue<
            List<DeploymentStepResponse>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentStepResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      exception: pulumi.decodeInput(
        map['exception'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fullStepIndex: pulumi.decodeInput(
        map['fullStepIndex'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentStepResponse.fromMap),
      ),
    );
  }
}
