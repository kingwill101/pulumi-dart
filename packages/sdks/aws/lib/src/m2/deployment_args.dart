// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_timeouts.dart';

/// {@template pulumi_m2_deployment_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_m2_deployment_deployment_args_doc}
class const DeploymentArgs({
  /// Application to deploy.
  required final pulumi.Input<String> applicationId,

  /// Version to application to deploy
  required final pulumi.Input<int> applicationVersion,

  /// Environment to deploy application to.
  required final pulumi.Input<String> environmentId,

  /// Stop the application during deployment, even if it is running.
  final pulumi.Input<bool?>? forceStop,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Start the application once deployed.
  required final pulumi.Input<bool> start,
  final pulumi.Input<DeploymentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'applicationVersion': applicationVersion,
      'environmentId': environmentId,
      'forceStop': ?forceStop,
      'region': ?region,
      'start': start,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      applicationVersion: pulumi.decodeInput(
        map['applicationVersion'],
        pulumi.decodeInt,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      forceStop: pulumi.decodeOptionalInput(
        map['forceStop'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeBool),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DeploymentTimeouts.fromMap,
      ),
    );
  }
}
