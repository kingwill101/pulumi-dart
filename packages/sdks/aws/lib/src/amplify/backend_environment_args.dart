// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_amplify_backend_environment_backend_environment_args_doc}
/// The set of arguments for BackendEnvironment.
/// {@endtemplate}
/// {@macro pulumi_amplify_backend_environment_backend_environment_args_doc}
class const BackendEnvironmentArgs({
  /// Unique ID for an Amplify app.
  required final pulumi.Input<String> appId,

  /// Name of deployment artifacts.
  final pulumi.Input<String?>? deploymentArtifacts,

  /// Name for the backend environment.
  required final pulumi.Input<String> environmentName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS CloudFormation stack name of a backend environment.
  final pulumi.Input<String?>? stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'deploymentArtifacts': ?deploymentArtifacts,
      'environmentName': environmentName,
      'region': ?region,
      'stackName': ?stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      deploymentArtifacts: pulumi.decodeOptionalInput(
        map['deploymentArtifacts'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stackName: pulumi.decodeOptionalInput(
        map['stackName'],
        pulumi.decodeString,
      ),
    );
  }
}
