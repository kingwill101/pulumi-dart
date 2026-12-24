// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resolver_caching_config.dart';
import 'resolver_pipeline_config.dart';
import 'resolver_runtime.dart';
import 'resolver_sync_config.dart';

/// {@template pulumi_appsync_resolver_resolver_args_doc}
/// The set of arguments for Resolver.
/// {@endtemplate}
/// {@macro pulumi_appsync_resolver_resolver_args_doc}
class const ResolverArgs({
  /// API ID for the GraphQL API.
  required final pulumi.Input<String> apiId,

  /// Caching Config. See Caching Config.
  final pulumi.Input<ResolverCachingConfig?>? cachingConfig,

  /// Function code that contains the request and response functions. When code is used, the runtime is required. The runtime value must be APPSYNC_JS.
  final pulumi.Input<String?>? code,

  /// Data source name.
  final pulumi.Input<String?>? dataSource,

  /// Field name from the schema defined in the GraphQL API.
  required final pulumi.Input<String> field,

  /// Resolver type. Valid values are `UNIT` and `PIPELINE`.
  final pulumi.Input<String?>? kind,

  /// Maximum batching size for a resolver. Valid values are between `0` and `2000`.
  final pulumi.Input<int?>? maxBatchSize,

  /// Caching configuration for the resolver. See Pipeline Config.
  final pulumi.Input<ResolverPipelineConfig?>? pipelineConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Request mapping template for UNIT resolver or 'before mapping template' for PIPELINE resolver. Required for non-Lambda resolvers.
  final pulumi.Input<String?>? requestTemplate,

  /// Response mapping template for UNIT resolver or 'after mapping template' for PIPELINE resolver. Required for non-Lambda resolvers.
  final pulumi.Input<String?>? responseTemplate,

  /// Runtime used by an AWS AppSync pipeline resolver or AWS AppSync function. Specifies the name and version of the runtime to use. Note that if a runtime is specified, code must also be specified. See Runtime.
  final pulumi.Input<ResolverRuntime?>? runtime,

  /// Sync configuration for a resolver. See Sync Config.
  final pulumi.Input<ResolverSyncConfig?>? syncConfig,

  /// Type name from the schema defined in the GraphQL API.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'cachingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ResolverCachingConfig,
            Map<String, dynamic>
          >(cachingConfig, (value) => value.toMap()),
      'code': ?code,
      'dataSource': ?dataSource,
      'field': field,
      'kind': ?kind,
      'maxBatchSize': ?maxBatchSize,
      'pipelineConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ResolverPipelineConfig,
            Map<String, dynamic>
          >(pipelineConfig, (value) => value.toMap()),
      'region': ?region,
      'requestTemplate': ?requestTemplate,
      'responseTemplate': ?responseTemplate,
      'runtime':
          ?pulumi.Input.mapOptionalInputValue<
            ResolverRuntime,
            Map<String, dynamic>
          >(runtime, (value) => value.toMap()),
      'syncConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ResolverSyncConfig,
            Map<String, dynamic>
          >(syncConfig, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      cachingConfig: pulumi.decodeOptionalObjectInput(
        map['cachingConfig'],
        ResolverCachingConfig.fromMap,
      ),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      maxBatchSize: pulumi.decodeOptionalInput(
        map['maxBatchSize'],
        pulumi.decodeInt,
      ),
      pipelineConfig: pulumi.decodeOptionalObjectInput(
        map['pipelineConfig'],
        ResolverPipelineConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestTemplate: pulumi.decodeOptionalInput(
        map['requestTemplate'],
        pulumi.decodeString,
      ),
      responseTemplate: pulumi.decodeOptionalInput(
        map['responseTemplate'],
        pulumi.decodeString,
      ),
      runtime: pulumi.decodeOptionalObjectInput(
        map['runtime'],
        ResolverRuntime.fromMap,
      ),
      syncConfig: pulumi.decodeOptionalObjectInput(
        map['syncConfig'],
        ResolverSyncConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
