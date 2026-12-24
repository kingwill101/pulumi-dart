// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_log_setting_response.dart';
import 'canary_setting_response.dart';
import 'method_setting_response.dart';
import 'tag_response.dart';

/// Definition of awsApiGatewayStage
class const AwsApiGatewayStagePropertiesResponse({
  /// Access log settings, including the access log format and access log destination ARN. The ``AccessLogSetting`` property type specifies settings for logging access in this stage.  ``AccessLogSetting`` is a property of the [AWS::ApiGateway::Stage](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-apigateway-stage.html) resource.
  final pulumi.Input<AccessLogSettingResponse?>? accessLogSetting,

  /// Specifies whether a cache cluster is enabled for the stage.
  final pulumi.Input<bool?>? cacheClusterEnabled,

  /// The stage's cache capacity in GB. For more information about choosing a cache size, see [Enabling API caching to enhance responsiveness](https://docs.aws.amazon.com/apigateway/latest/developerguide/api-gateway-caching.html).
  final pulumi.Input<String?>? cacheClusterSize,

  /// Settings for the canary deployment in this stage. Configuration settings of a canary deployment.
  final pulumi.Input<CanarySettingResponse?>? canarySetting,

  /// The identifier of a client certificate for an API stage.
  final pulumi.Input<String?>? clientCertificateId,

  /// The identifier of the Deployment that the stage points to.
  final pulumi.Input<String?>? deploymentId,

  /// The stage's description.
  final pulumi.Input<String?>? description,

  /// The version of the associated API documentation.
  final pulumi.Input<String?>? documentationVersion,

  /// A map that defines the method settings for a Stage resource. Keys (designated as ``/{method_setting_key`` below) are method paths defined as ``{resource_path}/{http_method}`` for an individual method override, or ``/\*/\*`` for overriding all methods in the stage.
  final pulumi.Input<List<MethodSettingResponse>?>? methodSettings,

  /// The string identifier of the associated RestApi.
  final pulumi.Input<String?>? restApiId,

  /// The name of the stage is the first path segment in the Uniform Resource Identifier (URI) of a call to API Gateway. Stage names can only contain alphanumeric characters, hyphens, and underscores. Maximum length is 128 characters.
  final pulumi.Input<String?>? stageName,

  /// The collection of tags. Each tag element is associated with a given resource.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// Specifies whether active tracing with X-ray is enabled for the Stage.
  final pulumi.Input<bool?>? tracingEnabled,

  /// A map (string-to-string map) that defines the stage variables, where the variable name is the key and the variable value is the value. Variable names are limited to alphanumeric characters. Values must match the following regular expression: ``[A-Za-z0-9-._~:/?#&=,]+``.
  final pulumi.Input<Map<String, String>?>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogSetting':
          ?pulumi.Input.mapOptionalInputValue<
            AccessLogSettingResponse,
            Map<String, dynamic>
          >(accessLogSetting, (value) => value.toMap()),
      'cacheClusterEnabled': ?cacheClusterEnabled,
      'cacheClusterSize': ?cacheClusterSize,
      'canarySetting':
          ?pulumi.Input.mapOptionalInputValue<
            CanarySettingResponse,
            Map<String, dynamic>
          >(canarySetting, (value) => value.toMap()),
      'clientCertificateId': ?clientCertificateId,
      'deploymentId': ?deploymentId,
      'description': ?description,
      'documentationVersion': ?documentationVersion,
      'methodSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<MethodSettingResponse>,
            List<Map<String, dynamic>>
          >(
            methodSettings,
            (value) =>
                pulumi.Input.encodeList<
                  MethodSettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restApiId': ?restApiId,
      'stageName': ?stageName,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tracingEnabled': ?tracingEnabled,
      'variables': ?variables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLogSetting: pulumi.decodeOptionalObjectInput(
        map['accessLogSetting'],
        AccessLogSettingResponse.fromMap,
      ),
      cacheClusterEnabled: pulumi.decodeOptionalInput(
        map['cacheClusterEnabled'],
        pulumi.decodeBool,
      ),
      cacheClusterSize: pulumi.decodeOptionalInput(
        map['cacheClusterSize'],
        pulumi.decodeString,
      ),
      canarySetting: pulumi.decodeOptionalObjectInput(
        map['canarySetting'],
        CanarySettingResponse.fromMap,
      ),
      clientCertificateId: pulumi.decodeOptionalInput(
        map['clientCertificateId'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentationVersion: pulumi.decodeOptionalInput(
        map['documentationVersion'],
        pulumi.decodeString,
      ),
      methodSettings: pulumi.decodeOptionalInput(
        map['methodSettings'],
        (value) =>
            pulumi.decodeObjectList(value, MethodSettingResponse.fromMap),
      ),
      restApiId: pulumi.decodeOptionalInput(
        map['restApiId'],
        pulumi.decodeString,
      ),
      stageName: pulumi.decodeOptionalInput(
        map['stageName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      tracingEnabled: pulumi.decodeOptionalInput(
        map['tracingEnabled'],
        pulumi.decodeBool,
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
