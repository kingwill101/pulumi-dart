// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_config_service_configuration_recorder_status_properties_response.dart';

/// Definition of ConfigServiceConfigurationRecorderStatus
class const ConfigServiceConfigurationRecorderStatusPropertiesResponse({
  /// Amazon Resource Name (ARN)
  final pulumi.Input<String?>? arn,

  /// AWS Account ID
  final pulumi.Input<String?>? awsAccountId,

  /// AWS Properties
  final pulumi.Input<
    AwsConfigServiceConfigurationRecorderStatusPropertiesResponse?
  >?
  awsProperties,

  /// AWS Region
  final pulumi.Input<String?>? awsRegion,

  /// AWS Source Schema
  final pulumi.Input<String?>? awsSourceSchema,

  /// AWS Tags
  final pulumi.Input<Map<String, String>?>? awsTags,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Public Cloud Connectors Resource ID
  final pulumi.Input<String?>? publicCloudConnectorsResourceId,

  /// Public Cloud Resource Name
  final pulumi.Input<String?>? publicCloudResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'awsProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AwsConfigServiceConfigurationRecorderStatusPropertiesResponse,
            Map<String, dynamic>
          >(awsProperties, (value) => value.toMap()),
      'awsRegion': ?awsRegion,
      'awsSourceSchema': ?awsSourceSchema,
      'awsTags': ?awsTags,
      'provisioningState': provisioningState,
      'publicCloudConnectorsResourceId': ?publicCloudConnectorsResourceId,
      'publicCloudResourceName': ?publicCloudResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      awsProperties: pulumi.decodeOptionalObjectInput(
        map['awsProperties'],
        AwsConfigServiceConfigurationRecorderStatusPropertiesResponse.fromMap,
      ),
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      awsSourceSchema: pulumi.decodeOptionalInput(
        map['awsSourceSchema'],
        pulumi.decodeString,
      ),
      awsTags: pulumi.decodeOptionalInput(
        map['awsTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicCloudConnectorsResourceId: pulumi.decodeOptionalInput(
        map['publicCloudConnectorsResourceId'],
        pulumi.decodeString,
      ),
      publicCloudResourceName: pulumi.decodeOptionalInput(
        map['publicCloudResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
