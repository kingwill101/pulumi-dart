// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_formation_type_logging_config.dart';

/// Result data returned by getCloudFormationType.
class const GetCloudFormationTypeResult({
  final String? arn,

  /// Identifier of the CloudFormation Type default version.
  final String? defaultVersionId,

  /// Deprecation status of the CloudFormation Type.
  final String? deprecatedStatus,

  /// Description of the CloudFormation Type.
  final String? description,

  /// URL of the documentation for the CloudFormation Type.
  final String? documentationUrl,

  /// ARN of the IAM Role used to register the CloudFormation Type.
  final String? executionRoleArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Whether the CloudFormation Type version is the default version.
  final bool? isDefaultVersion,

  /// List of objects containing logging configuration.
  final List<GetCloudFormationTypeLoggingConfig>? loggingConfigs,

  /// Provisioning behavior of the CloudFormation Type.
  final String? provisioningType,
  final String? region,

  /// JSON document of the CloudFormation Type schema.
  final String? schema,

  /// URL of the source code for the CloudFormation Type.
  final String? sourceUrl,
  final String? type,
  final String? typeArn,
  final String? typeName,
  final String? versionId,

  /// Scope of the CloudFormation Type.
  final String? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultVersionId': ?defaultVersionId,
      'deprecatedStatus': ?deprecatedStatus,
      'description': ?description,
      'documentationUrl': ?documentationUrl,
      'executionRoleArn': ?executionRoleArn,
      'id': ?id,
      'isDefaultVersion': ?isDefaultVersion,
      'loggingConfigs': ?switch (loggingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudFormationTypeLoggingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningType': ?provisioningType,
      'region': ?region,
      'schema': ?schema,
      'sourceUrl': ?sourceUrl,
      'type': ?type,
      'typeArn': ?typeArn,
      'typeName': ?typeName,
      'versionId': ?versionId,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      defaultVersionId: pulumi.decodeOptional(
        map['defaultVersionId'],
        pulumi.decodeString,
      ),
      deprecatedStatus: pulumi.decodeOptional(
        map['deprecatedStatus'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      documentationUrl: pulumi.decodeOptional(
        map['documentationUrl'],
        pulumi.decodeString,
      ),
      executionRoleArn: pulumi.decodeOptional(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefaultVersion: pulumi.decodeOptional(
        map['isDefaultVersion'],
        pulumi.decodeBool,
      ),
      loggingConfigs: pulumi.decodeOptional(
        map['loggingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudFormationTypeLoggingConfig.fromMap,
        ),
      ),
      provisioningType: pulumi.decodeOptional(
        map['provisioningType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      schema: pulumi.decodeOptional(map['schema'], pulumi.decodeString),
      sourceUrl: pulumi.decodeOptional(map['sourceUrl'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      typeArn: pulumi.decodeOptional(map['typeArn'], pulumi.decodeString),
      typeName: pulumi.decodeOptional(map['typeName'], pulumi.decodeString),
      versionId: pulumi.decodeOptional(map['versionId'], pulumi.decodeString),
      visibility: pulumi.decodeOptional(map['visibility'], pulumi.decodeString),
    );
  }
}
