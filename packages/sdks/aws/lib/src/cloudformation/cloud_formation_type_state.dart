// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_formation_type_logging_config.dart';

/// Input properties used for looking up and filtering CloudFormationType resources.
class const CloudFormationTypeState({
  /// (Optional) ARN of the CloudFormation Type version. See also `typeArn`.
  final pulumi.Input<String?>? arn,

  /// Identifier of the CloudFormation Type default version.
  final pulumi.Input<String?>? defaultVersionId,

  /// Deprecation status of the version.
  final pulumi.Input<String?>? deprecatedStatus,

  /// Description of the version.
  final pulumi.Input<String?>? description,

  /// URL of the documentation for the CloudFormation Type.
  final pulumi.Input<String?>? documentationUrl,

  /// ARN of the IAM Role for CloudFormation to assume when invoking the extension. If your extension calls AWS APIs in any of its handlers, you must create an IAM execution role that includes the necessary permissions to call those AWS APIs, and provision that execution role in your account. When CloudFormation needs to invoke the extension handler, CloudFormation assumes this execution role to create a temporary session token, which it then passes to the extension handler, thereby supplying your extension with the appropriate credentials.
  final pulumi.Input<String?>? executionRoleArn,

  /// Whether the CloudFormation Type version is the default version.
  final pulumi.Input<bool?>? isDefaultVersion,

  /// Configuration block containing logging configuration.
  final pulumi.Input<CloudFormationTypeLoggingConfig?>? loggingConfig,

  /// Provisioning behavior of the CloudFormation Type.
  final pulumi.Input<String?>? provisioningType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// JSON document of the CloudFormation Type schema.
  final pulumi.Input<String?>? schema,

  /// URL to the S3 bucket containing the extension project package that contains the necessary files for the extension you want to register. Must begin with `s3://` or `https://`. For example, `s3://example-bucket/example-object`.
  final pulumi.Input<String?>? schemaHandlerPackage,

  /// URL of the source code for the CloudFormation Type.
  final pulumi.Input<String?>? sourceUrl,

  /// CloudFormation Registry Type. For example, `RESOURCE` or `MODULE`.
  final pulumi.Input<String?>? type,

  /// (Optional) ARN of the CloudFormation Type. See also `arn`.
  final pulumi.Input<String?>? typeArn,

  /// CloudFormation Type name. For example, `ExampleCompany::ExampleService::ExampleResource`.
  final pulumi.Input<String?>? typeName,

  /// (Optional) Identifier of the CloudFormation Type version.
  final pulumi.Input<String?>? versionId,

  /// Scope of the CloudFormation Type.
  final pulumi.Input<String?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultVersionId': ?defaultVersionId,
      'deprecatedStatus': ?deprecatedStatus,
      'description': ?description,
      'documentationUrl': ?documentationUrl,
      'executionRoleArn': ?executionRoleArn,
      'isDefaultVersion': ?isDefaultVersion,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CloudFormationTypeLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'provisioningType': ?provisioningType,
      'region': ?region,
      'schema': ?schema,
      'schemaHandlerPackage': ?schemaHandlerPackage,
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      defaultVersionId: pulumi.decodeOptionalInput(
        map['defaultVersionId'],
        pulumi.decodeString,
      ),
      deprecatedStatus: pulumi.decodeOptionalInput(
        map['deprecatedStatus'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentationUrl: pulumi.decodeOptionalInput(
        map['documentationUrl'],
        pulumi.decodeString,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      isDefaultVersion: pulumi.decodeOptionalInput(
        map['isDefaultVersion'],
        pulumi.decodeBool,
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        CloudFormationTypeLoggingConfig.fromMap,
      ),
      provisioningType: pulumi.decodeOptionalInput(
        map['provisioningType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      schemaHandlerPackage: pulumi.decodeOptionalInput(
        map['schemaHandlerPackage'],
        pulumi.decodeString,
      ),
      sourceUrl: pulumi.decodeOptionalInput(
        map['sourceUrl'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeArn: pulumi.decodeOptionalInput(map['typeArn'], pulumi.decodeString),
      typeName: pulumi.decodeOptionalInput(
        map['typeName'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
    );
  }
}
