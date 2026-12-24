// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Deployment resources.
class const DeploymentState({
  /// Application ID. Must be between 4 and 7 characters in length.
  final pulumi.Input<String?>? applicationId,

  /// ARN of the AppConfig Deployment.
  final pulumi.Input<String?>? arn,

  /// Configuration profile ID. Must be between 4 and 7 characters in length.
  final pulumi.Input<String?>? configurationProfileId,

  /// Configuration version to deploy. Can be at most 1024 characters.
  final pulumi.Input<String?>? configurationVersion,

  /// Deployment number.
  final pulumi.Input<int?>? deploymentNumber,

  /// Deployment strategy ID or name of a predefined deployment strategy. See [Predefined Deployment Strategies](https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-creating-deployment-strategy.html#appconfig-creating-deployment-strategy-predefined) for more details.
  final pulumi.Input<String?>? deploymentStrategyId,

  /// Description of the deployment. Can be at most 1024 characters.
  final pulumi.Input<String?>? description,

  /// Environment ID. Must be between 4 and 7 characters in length.
  final pulumi.Input<String?>? environmentId,

  /// ARN of the KMS key used to encrypt configuration data.
  final pulumi.Input<String?>? kmsKeyArn,

  /// KMS key identifier (key ID, key alias, or key ARN). AppConfig uses this to encrypt the configuration data using a customer managed key.
  final pulumi.Input<String?>? kmsKeyIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the deployment.
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'arn': ?arn,
      'configurationProfileId': ?configurationProfileId,
      'configurationVersion': ?configurationVersion,
      'deploymentNumber': ?deploymentNumber,
      'deploymentStrategyId': ?deploymentStrategyId,
      'description': ?description,
      'environmentId': ?environmentId,
      'kmsKeyArn': ?kmsKeyArn,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configurationProfileId: pulumi.decodeOptionalInput(
        map['configurationProfileId'],
        pulumi.decodeString,
      ),
      configurationVersion: pulumi.decodeOptionalInput(
        map['configurationVersion'],
        pulumi.decodeString,
      ),
      deploymentNumber: pulumi.decodeOptionalInput(
        map['deploymentNumber'],
        pulumi.decodeInt,
      ),
      deploymentStrategyId: pulumi.decodeOptionalInput(
        map['deploymentStrategyId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      kmsKeyIdentifier: pulumi.decodeOptionalInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
