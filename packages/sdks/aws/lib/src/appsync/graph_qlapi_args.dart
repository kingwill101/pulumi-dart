// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'graph_qlapi_additional_authentication_provider.dart';
import 'graph_qlapi_enhanced_metrics_config.dart';
import 'graph_qlapi_lambda_authorizer_config.dart';
import 'graph_qlapi_log_config.dart';
import 'graph_qlapi_openid_connect_config.dart';
import 'graph_qlapi_user_pool_config.dart';

/// {@template pulumi_appsync_graph_qlapi_graph_qlapi_args_doc}
/// The set of arguments for GraphQLApi.
/// {@endtemplate}
/// {@macro pulumi_appsync_graph_qlapi_graph_qlapi_args_doc}
class const GraphQLApiArgs({
  /// One or more additional authentication providers for the GraphQL API. See `additionalAuthenticationProvider` Block for details.
  final pulumi.Input<List<GraphQLApiAdditionalAuthenticationProvider>?>?
  additionalAuthenticationProviders,

  /// API type. Valid values are `GRAPHQL` or `MERGED`. A `MERGED` type requires `mergedApiExecutionRoleArn` to be set.
  final pulumi.Input<String?>? apiType,

  /// Authentication type. Valid values: `API_KEY`, `AWS_IAM`, `AMAZON_COGNITO_USER_POOLS`, `OPENID_CONNECT`, `AWS_LAMBDA`
  required final pulumi.Input<String> authenticationType,

  /// Enables and controls the enhanced metrics feature. See `enhancedMetricsConfig` Block for details.
  final pulumi.Input<GraphQLApiEnhancedMetricsConfig?>? enhancedMetricsConfig,

  /// Sets the value of the GraphQL API to enable (`ENABLED`) or disable (`DISABLED`) introspection. If no value is provided, the introspection configuration will be set to ENABLED by default. This field will produce an error if the operation attempts to use the introspection feature while this field is disabled. For more information about introspection, see [GraphQL introspection](https://graphql.org/learn/introspection/).
  final pulumi.Input<String?>? introspectionConfig,

  /// Nested argument containing Lambda authorizer configuration. See `lambdaAuthorizerConfig` Block for details.
  final pulumi.Input<GraphQLApiLambdaAuthorizerConfig?>? lambdaAuthorizerConfig,

  /// Nested argument containing logging configuration. See `logConfig` Block for details.
  final pulumi.Input<GraphQLApiLogConfig?>? logConfig,

  /// ARN of the execution role when `apiType` is set to `MERGED`.
  final pulumi.Input<String?>? mergedApiExecutionRoleArn,

  /// User-supplied name for the GraphQL API.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Nested argument containing OpenID Connect configuration. See `openidConnectConfig` Block for details.
  final pulumi.Input<GraphQLApiOpenidConnectConfig?>? openidConnectConfig,

  /// Maximum depth a query can have in a single request. Depth refers to the amount of nested levels allowed in the body of query. The default value is `0` (or unspecified), which indicates there's no depth limit. If you set a limit, it can be between `1` and `75` nested levels. This field will produce a limit error if the operation falls out of bounds.
  ///
  /// Note that fields can still be set to nullable or non-nullable. If a non-nullable field produces an error, the error will be thrown upwards to the first nullable field available.
  final pulumi.Input<int?>? queryDepthLimit,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Maximum number of resolvers that can be invoked in a single request. The default value is `0` (or unspecified), which will set the limit to `10000`. When specified, the limit value can be between `1` and `10000`. This field will produce a limit error if the operation falls out of bounds.
  final pulumi.Input<int?>? resolverCountLimit,

  /// Schema definition, in GraphQL schema language format. This provider cannot perform drift detection of this configuration.
  final pulumi.Input<String?>? schema,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Amazon Cognito User Pool configuration. See `userPoolConfig` Block for details.
  final pulumi.Input<GraphQLApiUserPoolConfig?>? userPoolConfig,

  /// Sets the value of the GraphQL API to public (`GLOBAL`) or private (`PRIVATE`). If no value is provided, the visibility will be set to `GLOBAL` by default. This value cannot be changed once the API has been created.
  final pulumi.Input<String?>? visibility,

  /// Whether tracing with X-ray is enabled. Defaults to false.
  final pulumi.Input<bool?>? xrayEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAuthenticationProviders':
          ?pulumi.Input.mapOptionalInputValue<
            List<GraphQLApiAdditionalAuthenticationProvider>,
            List<Map<String, dynamic>>
          >(
            additionalAuthenticationProviders,
            (value) =>
                pulumi.Input.encodeList<
                  GraphQLApiAdditionalAuthenticationProvider,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiType': ?apiType,
      'authenticationType': authenticationType,
      'enhancedMetricsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GraphQLApiEnhancedMetricsConfig,
            Map<String, dynamic>
          >(enhancedMetricsConfig, (value) => value.toMap()),
      'introspectionConfig': ?introspectionConfig,
      'lambdaAuthorizerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GraphQLApiLambdaAuthorizerConfig,
            Map<String, dynamic>
          >(lambdaAuthorizerConfig, (value) => value.toMap()),
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GraphQLApiLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'mergedApiExecutionRoleArn': ?mergedApiExecutionRoleArn,
      'name': ?name,
      'openidConnectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GraphQLApiOpenidConnectConfig,
            Map<String, dynamic>
          >(openidConnectConfig, (value) => value.toMap()),
      'queryDepthLimit': ?queryDepthLimit,
      'region': ?region,
      'resolverCountLimit': ?resolverCountLimit,
      'schema': ?schema,
      'tags': ?tags,
      'userPoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GraphQLApiUserPoolConfig,
            Map<String, dynamic>
          >(userPoolConfig, (value) => value.toMap()),
      'visibility': ?visibility,
      'xrayEnabled': ?xrayEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalAuthenticationProviders: pulumi.decodeOptionalInput(
        map['additionalAuthenticationProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          GraphQLApiAdditionalAuthenticationProvider.fromMap,
        ),
      ),
      apiType: pulumi.decodeOptionalInput(map['apiType'], pulumi.decodeString),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      enhancedMetricsConfig: pulumi.decodeOptionalObjectInput(
        map['enhancedMetricsConfig'],
        GraphQLApiEnhancedMetricsConfig.fromMap,
      ),
      introspectionConfig: pulumi.decodeOptionalInput(
        map['introspectionConfig'],
        pulumi.decodeString,
      ),
      lambdaAuthorizerConfig: pulumi.decodeOptionalObjectInput(
        map['lambdaAuthorizerConfig'],
        GraphQLApiLambdaAuthorizerConfig.fromMap,
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        GraphQLApiLogConfig.fromMap,
      ),
      mergedApiExecutionRoleArn: pulumi.decodeOptionalInput(
        map['mergedApiExecutionRoleArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openidConnectConfig: pulumi.decodeOptionalObjectInput(
        map['openidConnectConfig'],
        GraphQLApiOpenidConnectConfig.fromMap,
      ),
      queryDepthLimit: pulumi.decodeOptionalInput(
        map['queryDepthLimit'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resolverCountLimit: pulumi.decodeOptionalInput(
        map['resolverCountLimit'],
        pulumi.decodeInt,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userPoolConfig: pulumi.decodeOptionalObjectInput(
        map['userPoolConfig'],
        GraphQLApiUserPoolConfig.fromMap,
      ),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
      xrayEnabled: pulumi.decodeOptionalInput(
        map['xrayEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
