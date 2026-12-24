// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_last_deployment_failure_reason.dart';

class const EnvironmentLastDeployment({
  required final pulumi.Input<String> deploymentId,
  required final pulumi.Input<String> deploymentStatus,
  required final pulumi.Input<String> deploymentType,
  required final pulumi.Input<List<EnvironmentLastDeploymentFailureReason>>
  failureReasons,
  required final pulumi.Input<bool> isDeploymentComplete,
  required final pulumi.Input<List<String>> messages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': deploymentId,
      'deploymentStatus': deploymentStatus,
      'deploymentType': deploymentType,
      'failureReasons':
          pulumi.Input.mapInputValue<
            List<EnvironmentLastDeploymentFailureReason>,
            List<Map<String, dynamic>>
          >(
            failureReasons,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentLastDeploymentFailureReason,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isDeploymentComplete': isDeploymentComplete,
      'messages': messages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      deploymentStatus: pulumi.decodeInput(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      failureReasons: pulumi.decodeInput(
        map['failureReasons'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentLastDeploymentFailureReason.fromMap,
        ),
      ),
      isDeploymentComplete: pulumi.decodeInput(
        map['isDeploymentComplete'],
        pulumi.decodeBool,
      ),
      messages: pulumi.decodeInput(
        map['messages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
