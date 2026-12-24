// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_response.dart';

/// Information regarding a deployment.
class const DeploymentInfoResponse({
  /// Deployment information.
  final pulumi.Input<DeploymentResponse?>? deployment,

  /// Status while fetching the last deployment.
  final pulumi.Input<String?>? deploymentFetchStatus,

  /// Additional details about the deployment that can be shown to the user.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentResponse,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'deploymentFetchStatus': ?deploymentFetchStatus,
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        DeploymentResponse.fromMap,
      ),
      deploymentFetchStatus: pulumi.decodeOptionalInput(
        map['deploymentFetchStatus'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
