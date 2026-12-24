// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfig_deployment_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_appconfig_deployment_deployment_args_doc}
class const DeploymentArgs({
  /// Application ID. Must be between 4 and 7 characters in length.
  required final pulumi.Input<String> applicationId,

  /// Configuration profile ID. Must be between 4 and 7 characters in length.
  required final pulumi.Input<String> configurationProfileId,

  /// Configuration version to deploy. Can be at most 1024 characters.
  required final pulumi.Input<String> configurationVersion,

  /// Deployment strategy ID or name of a predefined deployment strategy. See [Predefined Deployment Strategies](https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-creating-deployment-strategy.html#appconfig-creating-deployment-strategy-predefined) for more details.
  required final pulumi.Input<String> deploymentStrategyId,

  /// Description of the deployment. Can be at most 1024 characters.
  final pulumi.Input<String?>? description,

  /// Environment ID. Must be between 4 and 7 characters in length.
  required final pulumi.Input<String> environmentId,

  /// KMS key identifier (key ID, key alias, or key ARN). AppConfig uses this to encrypt the configuration data using a customer managed key.
  final pulumi.Input<String?>? kmsKeyIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'configurationProfileId': configurationProfileId,
      'configurationVersion': configurationVersion,
      'deploymentStrategyId': deploymentStrategyId,
      'description': ?description,
      'environmentId': environmentId,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      configurationProfileId: pulumi.decodeInput(
        map['configurationProfileId'],
        pulumi.decodeString,
      ),
      configurationVersion: pulumi.decodeInput(
        map['configurationVersion'],
        pulumi.decodeString,
      ),
      deploymentStrategyId: pulumi.decodeInput(
        map['deploymentStrategyId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      kmsKeyIdentifier: pulumi.decodeOptionalInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
