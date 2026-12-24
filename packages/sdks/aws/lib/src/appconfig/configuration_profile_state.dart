// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_profile_validator.dart';

/// Input properties used for looking up and filtering ConfigurationProfile resources.
class const ConfigurationProfileState({
  /// Application ID. Must be between 4 and 7 characters in length.
  final pulumi.Input<String?>? applicationId,

  /// ARN of the AppConfig Configuration Profile.
  final pulumi.Input<String?>? arn,

  /// Configuration profile ID.
  final pulumi.Input<String?>? configurationProfileId,

  /// Description of the configuration profile. Can be at most 1024 characters.
  final pulumi.Input<String?>? description,

  /// Identifier for a KMS key to encrypt new configuration data versions in the AppConfig hosted configuration store. This attribute is only used for hosted configuration types. The identifier can be an KMS key ID, alias, or the ARN of the key ID or alias.
  final pulumi.Input<String?>? kmsKeyIdentifier,

  /// URI to locate the configuration. You can specify the AWS AppConfig hosted configuration store, Systems Manager (SSM) document, an SSM Parameter Store parameter, or an Amazon S3 object. For the hosted configuration store, specify `hosted`. For an SSM document, specify either the document name in the format `ssm-document://&lt;Document_name&gt;` or the ARN. For a parameter, specify either the parameter name in the format `ssm-parameter://&lt;Parameter_name&gt;` or the ARN. For an Amazon S3 object, specify the URI in the following format: `s3://&lt;bucket&gt;/&lt;objectKey&gt;`.
  final pulumi.Input<String?>? locationUri,

  /// Name for the configuration profile. Must be between 1 and 128 characters in length.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM role with permission to access the configuration at the specified `locationUri`. A retrieval role ARN is not required for configurations stored in the AWS AppConfig `hosted` configuration store. It is required for all other sources that store your configuration.
  final pulumi.Input<String?>? retrievalRoleArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of configurations contained in the profile. Valid values: `AWS.AppConfig.FeatureFlags` and `AWS.Freeform`.  Default: `AWS.Freeform`.
  final pulumi.Input<String?>? type,

  /// Set of methods for validating the configuration. Maximum of 2. See `validator` Block below for more details.
  final pulumi.Input<List<ConfigurationProfileValidator>?>? validators,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'arn': ?arn,
      'configurationProfileId': ?configurationProfileId,
      'description': ?description,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'locationUri': ?locationUri,
      'name': ?name,
      'region': ?region,
      'retrievalRoleArn': ?retrievalRoleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'validators':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationProfileValidator>,
            List<Map<String, dynamic>>
          >(
            validators,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationProfileValidator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyIdentifier: pulumi.decodeOptionalInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      locationUri: pulumi.decodeOptionalInput(
        map['locationUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retrievalRoleArn: pulumi.decodeOptionalInput(
        map['retrievalRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      validators: pulumi.decodeOptionalInput(
        map['validators'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationProfileValidator.fromMap,
        ),
      ),
    );
  }
}
