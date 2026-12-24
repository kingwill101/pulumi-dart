// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_step_response.dart';

/// The ECE action plan deployment status for AzureStackHCI Cluster.
class const EceActionStatusResponse({
  /// Status of ECE action AzureStackHCI Cluster Deployment.
  required final pulumi.Input<String> status,

  /// List of steps of AzureStackHCI Cluster Deployment.
  required final pulumi.Input<List<DeploymentStepResponse>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) =>
            pulumi.decodeObjectList(value, DeploymentStepResponse.fromMap),
      ),
    );
  }
}
