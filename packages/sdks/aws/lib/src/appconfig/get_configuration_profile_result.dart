// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_configuration_profile_validator.dart';

/// Result data returned by getConfigurationProfile.
class const GetConfigurationProfileResult({
  final String? applicationId,

  /// ARN of the Configuration Profile.
  final String? arn,
  final String? configurationProfileId,

  /// Description of the Configuration Profile.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// KMS key identifier for encrypting the configuration data.
  final String? kmsKeyIdentifier,

  /// Location URI of the Configuration Profile.
  final String? locationUri,

  /// Name of the Configuration Profile.
  final String? name,
  final String? region,

  /// ARN of an IAM role with permission to access the configuration at the specified location_uri.
  final String? retrievalRoleArn,

  /// Map of tags for the resource.
  final Map<String, String>? tags,

  /// Type of validator. Valid values: JSON_SCHEMA and LAMBDA.
  final String? type,

  /// Nested list of methods for validating the configuration.
  final List<GetConfigurationProfileValidator>? validators,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'arn': ?arn,
      'configurationProfileId': ?configurationProfileId,
      'description': ?description,
      'id': ?id,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'locationUri': ?locationUri,
      'name': ?name,
      'region': ?region,
      'retrievalRoleArn': ?retrievalRoleArn,
      'tags': ?tags,
      'type': ?type,
      'validators': ?switch (validators) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationProfileValidator,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptional(
        map['applicationId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      configurationProfileId: pulumi.decodeOptional(
        map['configurationProfileId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyIdentifier: pulumi.decodeOptional(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      locationUri: pulumi.decodeOptional(
        map['locationUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      retrievalRoleArn: pulumi.decodeOptional(
        map['retrievalRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validators: pulumi.decodeOptional(
        map['validators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationProfileValidator.fromMap,
        ),
      ),
    );
  }
}
