// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BackendEnvironment resources.
class const BackendEnvironmentState({
  /// Unique ID for an Amplify app.
  final pulumi.Input<String?>? appId,

  /// ARN for a backend environment that is part of an Amplify app.
  final pulumi.Input<String?>? arn,

  /// Name of deployment artifacts.
  final pulumi.Input<String?>? deploymentArtifacts,

  /// Name for the backend environment.
  final pulumi.Input<String?>? environmentName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS CloudFormation stack name of a backend environment.
  final pulumi.Input<String?>? stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'arn': ?arn,
      'deploymentArtifacts': ?deploymentArtifacts,
      'environmentName': ?environmentName,
      'region': ?region,
      'stackName': ?stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deploymentArtifacts: pulumi.decodeOptionalInput(
        map['deploymentArtifacts'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeOptionalInput(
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
