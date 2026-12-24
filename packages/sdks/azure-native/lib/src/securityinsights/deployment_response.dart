// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description about a deployment.
class const DeploymentResponse({
  /// Deployment identifier.
  final pulumi.Input<String?>? deploymentId,

  /// Url to access repository action logs.
  final pulumi.Input<String?>? deploymentLogsUrl,

  /// The outcome of the deployment.
  final pulumi.Input<String?>? deploymentResult,

  /// Current status of the deployment.
  final pulumi.Input<String?>? deploymentState,

  /// The time when the deployment finished.
  final pulumi.Input<String?>? deploymentTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'deploymentLogsUrl': ?deploymentLogsUrl,
      'deploymentResult': ?deploymentResult,
      'deploymentState': ?deploymentState,
      'deploymentTime': ?deploymentTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      deploymentLogsUrl: pulumi.decodeOptionalInput(
        map['deploymentLogsUrl'],
        pulumi.decodeString,
      ),
      deploymentResult: pulumi.decodeOptionalInput(
        map['deploymentResult'],
        pulumi.decodeString,
      ),
      deploymentState: pulumi.decodeOptionalInput(
        map['deploymentState'],
        pulumi.decodeString,
      ),
      deploymentTime: pulumi.decodeOptionalInput(
        map['deploymentTime'],
        pulumi.decodeString,
      ),
    );
  }
}
