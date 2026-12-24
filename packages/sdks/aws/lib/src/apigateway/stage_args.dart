// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stage_access_log_settings.dart';
import 'stage_canary_settings.dart';

/// {@template pulumi_apigateway_stage_stage_args_doc}
/// The set of arguments for Stage.
/// {@endtemplate}
/// {@macro pulumi_apigateway_stage_stage_args_doc}
class const StageArgs({
  /// Enables access logs for the API stage. See `accessLogSettings` Block below.
  final pulumi.Input<StageAccessLogSettings?>? accessLogSettings,

  /// Whether a cache cluster is enabled for the stage
  final pulumi.Input<bool?>? cacheClusterEnabled,

  /// Size of the cache cluster for the stage, if enabled. Allowed values include `0.5`, `1.6`, `6.1`, `13.5`, `28.4`, `58.2`, `118` and `237`.
  final pulumi.Input<String?>? cacheClusterSize,

  /// Configuration settings of a canary deployment. See `canarySettings` Block below.
  final pulumi.Input<StageCanarySettings?>? canarySettings,

  /// Identifier of a client certificate for the stage.
  final pulumi.Input<String?>? clientCertificateId,

  /// ID of the deployment that the stage points to
  required final pulumi.Input<dynamic> deployment,

  /// Description of the stage.
  final pulumi.Input<String?>? description,

  /// Version of the associated API documentation.
  final pulumi.Input<String?>? documentationVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the associated REST API
  required final pulumi.Input<dynamic> restApi,

  /// Name of the stage
  required final pulumi.Input<String> stageName,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map that defines the stage variables.
  final pulumi.Input<Map<String, String>?>? variables,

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
      'cacheClusterEnabled': ?cacheClusterEnabled,
      'cacheClusterSize': ?cacheClusterSize,
      'canarySettings':
          ?pulumi.Input.mapOptionalInputValue<
            StageCanarySettings,
            Map<String, dynamic>
          >(canarySettings, (value) => value.toMap()),
      'clientCertificateId': ?clientCertificateId,
      'deployment': deployment,
      'description': ?description,
      'documentationVersion': ?documentationVersion,
      'region': ?region,
      'restApi': restApi,
      'stageName': stageName,
      'tags': ?tags,
      'variables': ?variables,
      'xrayTracingEnabled': ?xrayTracingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLogSettings: pulumi.decodeOptionalObjectInput(
        map['accessLogSettings'],
        StageAccessLogSettings.fromMap,
      ),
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
      deployment: pulumi.decodeInput(map['deployment'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentationVersion: pulumi.decodeOptionalInput(
        map['documentationVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeInput(map['restApi'], (value) => value),
      stageName: pulumi.decodeInput(map['stageName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      xrayTracingEnabled: pulumi.decodeOptionalInput(
        map['xrayTracingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
