// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stage_access_log_settings.dart';
import 'stage_canary_settings.dart';

/// Input properties used for looking up and filtering Stage resources.
class const StageState({
  /// Enables access logs for the API stage. See `accessLogSettings` Block below.
  final pulumi.Input<StageAccessLogSettings?>? accessLogSettings,

  /// ARN
  final pulumi.Input<String?>? arn,

  /// Whether a cache cluster is enabled for the stage
  final pulumi.Input<bool?>? cacheClusterEnabled,

  /// Size of the cache cluster for the stage, if enabled. Allowed values include `0.5`, `1.6`, `6.1`, `13.5`, `28.4`, `58.2`, `118` and `237`.
  final pulumi.Input<String?>? cacheClusterSize,

  /// Configuration settings of a canary deployment. See `canarySettings` Block below.
  final pulumi.Input<StageCanarySettings?>? canarySettings,

  /// Identifier of a client certificate for the stage.
  final pulumi.Input<String?>? clientCertificateId,

  /// ID of the deployment that the stage points to
  final pulumi.Input<dynamic>? deployment,

  /// Description of the stage.
  final pulumi.Input<String?>? description,

  /// Version of the associated API documentation.
  final pulumi.Input<String?>? documentationVersion,

  /// Execution ARN to be used in `lambdaPermission`'s `sourceArn` when allowing API Gateway to invoke a Lambda function, e.g., `arn:aws:execute-api:eu-west-2:123456789012:z4675bid1j/prod`
  final pulumi.Input<String?>? executionArn,

  /// URL to invoke the API pointing to the stage, e.g., `https://z4675bid1j.execute-api.eu-west-2.amazonaws.com/prod`
  final pulumi.Input<String?>? invokeUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the associated REST API
  final pulumi.Input<dynamic>? restApi,

  /// Name of the stage
  final pulumi.Input<String?>? stageName,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Map that defines the stage variables.
  final pulumi.Input<Map<String, String>?>? variables,

  /// ARN of the WebAcl associated with the Stage.
  final pulumi.Input<String?>? webAclArn,

  /// Whether active tracing with X-ray is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? xrayTracingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StageAccessLogSettings,
            Map<String, dynamic>
          >(accessLogSettings, (value) => value.toMap()),
      'arn': ?arn,
      'cacheClusterEnabled': ?cacheClusterEnabled,
      'cacheClusterSize': ?cacheClusterSize,
      'canarySettings':
          ?pulumi.Input.mapOptionalInputValue<
            StageCanarySettings,
            Map<String, dynamic>
          >(canarySettings, (value) => value.toMap()),
      'clientCertificateId': ?clientCertificateId,
      'deployment': ?deployment,
      'description': ?description,
      'documentationVersion': ?documentationVersion,
      'executionArn': ?executionArn,
      'invokeUrl': ?invokeUrl,
      'region': ?region,
      'restApi': ?restApi,
      'stageName': ?stageName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'variables': ?variables,
      'webAclArn': ?webAclArn,
      'xrayTracingEnabled': ?xrayTracingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLogSettings: pulumi.decodeOptionalObjectInput(
        map['accessLogSettings'],
        StageAccessLogSettings.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cacheClusterEnabled: pulumi.decodeOptionalInput(
        map['cacheClusterEnabled'],
        pulumi.decodeBool,
      ),
      cacheClusterSize: pulumi.decodeOptionalInput(
        map['cacheClusterSize'],
        pulumi.decodeString,
      ),
      canarySettings: pulumi.decodeOptionalObjectInput(
        map['canarySettings'],
        StageCanarySettings.fromMap,
      ),
      clientCertificateId: pulumi.decodeOptionalInput(
        map['clientCertificateId'],
        pulumi.decodeString,
      ),
      deployment: pulumi.decodeOptionalInput(
        map['deployment'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentationVersion: pulumi.decodeOptionalInput(
        map['documentationVersion'],
        pulumi.decodeString,
      ),
      executionArn: pulumi.decodeOptionalInput(
        map['executionArn'],
        pulumi.decodeString,
      ),
      invokeUrl: pulumi.decodeOptionalInput(
        map['invokeUrl'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeOptionalInput(map['restApi'], (value) => value),
      stageName: pulumi.decodeOptionalInput(
        map['stageName'],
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
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webAclArn: pulumi.decodeOptionalInput(
        map['webAclArn'],
        pulumi.decodeString,
      ),
      xrayTracingEnabled: pulumi.decodeOptionalInput(
        map['xrayTracingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
