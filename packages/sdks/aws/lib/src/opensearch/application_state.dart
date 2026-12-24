// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_app_config.dart';
import 'application_data_source.dart';
import 'application_iam_identity_center_options.dart';
import 'application_timeouts.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// Configuration block(s) for OpenSearch application settings. See `appConfig` Block below.
  final pulumi.Input<List<ApplicationAppConfig>?>? appConfigs,

  /// ARN of the OpenSearch application.
  final pulumi.Input<String?>? arn,

  /// Configuration block(s) for data sources to link to the OpenSearch application. See `dataSource` Block below.
  final pulumi.Input<List<ApplicationDataSource>?>? dataSources,

  /// Endpoint URL of the OpenSearch application.
  final pulumi.Input<String?>? endpoint,

  /// Configuration block for integrating AWS IAM Identity Center with the OpenSearch application. See `iamIdentityCenterOptions` Block below.
  final pulumi.Input<ApplicationIamIdentityCenterOptions?>?
  iamIdentityCenterOptions,

  /// ARN of the KMS key used to encrypt the application's data at rest.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Unique name of the OpenSearch application. Names must be unique within an AWS Region for each account. Must be between 3 and 30 characters, start with a lowercase letter, and contain only lowercase letters, numbers, and hyphens.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ApplicationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationAppConfig>,
            List<Map<String, dynamic>>
          >(
            appConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationAppConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'dataSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationDataSource>,
            List<Map<String, dynamic>>
          >(
            dataSources,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endpoint': ?endpoint,
      'iamIdentityCenterOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationIamIdentityCenterOptions,
            Map<String, dynamic>
          >(iamIdentityCenterOptions, (value) => value.toMap()),
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appConfigs: pulumi.decodeOptionalInput(
        map['appConfigs'],
        (value) => pulumi.decodeObjectList(value, ApplicationAppConfig.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      dataSources: pulumi.decodeOptionalInput(
        map['dataSources'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationDataSource.fromMap),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      iamIdentityCenterOptions: pulumi.decodeOptionalObjectInput(
        map['iamIdentityCenterOptions'],
        ApplicationIamIdentityCenterOptions.fromMap,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ApplicationTimeouts.fromMap,
      ),
    );
  }
}
