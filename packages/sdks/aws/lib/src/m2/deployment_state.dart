// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_timeouts.dart';

/// Input properties used for looking up and filtering Deployment resources.
class const DeploymentState({
  /// Application to deploy.
  final pulumi.Input<String?>? applicationId,

  /// Version to application to deploy
  final pulumi.Input<int?>? applicationVersion,

  /// Unique identifier of the deployment.
  final pulumi.Input<String?>? deploymentId,

  /// Environment to deploy application to.
  final pulumi.Input<String?>? environmentId,

  /// Stop the application during deployment, even if it is running.
  final pulumi.Input<bool?>? forceStop,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Start the application once deployed.
  final pulumi.Input<bool?>? start,
  final pulumi.Input<DeploymentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'applicationVersion': ?applicationVersion,
      'deploymentId': ?deploymentId,
      'environmentId': ?environmentId,
      'forceStop': ?forceStop,
      'region': ?region,
      'start': ?start,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      applicationVersion: pulumi.decodeOptionalInput(
        map['applicationVersion'],
        pulumi.decodeInt,
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      forceStop: pulumi.decodeOptionalInput(
        map['forceStop'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeBool),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DeploymentTimeouts.fromMap,
      ),
    );
  }
}
