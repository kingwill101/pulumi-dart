// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_gateway_api_metadata.dart';
import 'spring_cloud_gateway_client_authorization.dart';
import 'spring_cloud_gateway_cors.dart';
import 'spring_cloud_gateway_local_response_cache_per_instance.dart';
import 'spring_cloud_gateway_local_response_cache_per_route.dart';
import 'spring_cloud_gateway_quota.dart';
import 'spring_cloud_gateway_sso.dart';

/// Input properties used for looking up and filtering SpringCloudGateway resources.
class const SpringCloudGatewayState({
  /// A `apiMetadata` block as defined below.
  final pulumi.Input<SpringCloudGatewayApiMetadata?>? apiMetadata,

  /// Specifies a list of Spring Cloud Application Performance Monitoring IDs.
  final pulumi.Input<List<String>?>? applicationPerformanceMonitoringIds,

  /// Specifies a list of application performance monitoring types used in the Spring Cloud Gateway. The allowed values are `AppDynamics`, `ApplicationInsights`, `Dynatrace`, `ElasticAPM` and `NewRelic`.
  final pulumi.Input<List<String>?>? applicationPerformanceMonitoringTypes,

  /// A `clientAuthorization` block as defined below.
  final pulumi.Input<SpringCloudGatewayClientAuthorization?>?
  clientAuthorization,

  /// A `cors` block as defined below.
  final pulumi.Input<SpringCloudGatewayCors?>? cors,

  /// Specifies the environment variables of the Spring Cloud Gateway as a map of key-value pairs.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// is only https is allowed?
  final pulumi.Input<bool?>? httpsOnly,

  /// Specifies the required instance count of the Spring Cloud Gateway. Possible Values are between `1` and `500`. Defaults to `1` if not specified.
  final pulumi.Input<int?>? instanceCount,

  /// A `localResponseCachePerInstance` block as defined below. Only one of `localResponseCachePerInstance` or `localResponseCachePerRoute` can be specified.
  final pulumi.Input<SpringCloudGatewayLocalResponseCachePerInstance?>?
  localResponseCachePerInstance,

  /// A `localResponseCachePerRoute` block as defined below. Only one of `localResponseCachePerInstance` or `localResponseCachePerRoute` can be specified.
  final pulumi.Input<SpringCloudGatewayLocalResponseCachePerRoute?>?
  localResponseCachePerRoute,

  /// The name which should be used for this Spring Cloud Gateway. Changing this forces a new Spring Cloud Gateway to be created. The only possible value is `default`.
  final pulumi.Input<String?>? name,

  /// Indicates whether the Spring Cloud Gateway exposes endpoint.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// A `quota` block as defined below.
  final pulumi.Input<SpringCloudGatewayQuota?>? quota,

  /// Specifies the sensitive environment variables of the Spring Cloud Gateway as a map of key-value pairs.
  final pulumi.Input<Map<String, String>?>? sensitiveEnvironmentVariables,

  /// The ID of the Spring Cloud Service. Changing this forces a new Spring Cloud Gateway to be created.
  final pulumi.Input<String?>? springCloudServiceId,

  /// A `sso` block as defined below.
  final pulumi.Input<SpringCloudGatewaySso?>? sso,

  /// URL of the Spring Cloud Gateway, exposed when 'public_network_access_enabled' is true.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudGatewayApiMetadata,
            Map<String, dynamic>
          >(apiMetadata, (value) => value.toMap()),
      'applicationPerformanceMonitoringIds':
          ?applicationPerformanceMonitoringIds,
      'applicationPerformanceMonitoringTypes':
          ?applicationPerformanceMonitoringTypes,
      'clientAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudGatewayClientAuthorization,
            Map<String, dynamic>
          >(clientAuthorization, (value) => value.toMap()),
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudGatewayCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'environmentVariables': ?environmentVariables,
      'httpsOnly': ?httpsOnly,
      'instanceCount': ?instanceCount,
      'localResponseCachePerInstance':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudGatewayLocalResponseCachePerInstance,
            Map<String, dynamic>
          >(localResponseCachePerInstance, (value) => value.toMap()),
      'localResponseCachePerRoute':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudGatewayLocalResponseCachePerRoute,
            Map<String, dynamic>
          >(localResponseCachePerRoute, (value) => value.toMap()),
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudGatewayQuota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'sensitiveEnvironmentVariables': ?sensitiveEnvironmentVariables,
      'springCloudServiceId': ?springCloudServiceId,
      'sso':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudGatewaySso,
            Map<String, dynamic>
          >(sso, (value) => value.toMap()),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiMetadata: pulumi.decodeOptionalObjectInput(
        map['apiMetadata'],
        SpringCloudGatewayApiMetadata.fromMap,
      ),
      applicationPerformanceMonitoringIds: pulumi.decodeOptionalInput(
        map['applicationPerformanceMonitoringIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applicationPerformanceMonitoringTypes: pulumi.decodeOptionalInput(
        map['applicationPerformanceMonitoringTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientAuthorization: pulumi.decodeOptionalObjectInput(
        map['clientAuthorization'],
        SpringCloudGatewayClientAuthorization.fromMap,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        SpringCloudGatewayCors.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      localResponseCachePerInstance: pulumi.decodeOptionalObjectInput(
        map['localResponseCachePerInstance'],
        SpringCloudGatewayLocalResponseCachePerInstance.fromMap,
      ),
      localResponseCachePerRoute: pulumi.decodeOptionalObjectInput(
        map['localResponseCachePerRoute'],
        SpringCloudGatewayLocalResponseCachePerRoute.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        SpringCloudGatewayQuota.fromMap,
      ),
      sensitiveEnvironmentVariables: pulumi.decodeOptionalInput(
        map['sensitiveEnvironmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      springCloudServiceId: pulumi.decodeOptionalInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
      sso: pulumi.decodeOptionalObjectInput(
        map['sso'],
        SpringCloudGatewaySso.fromMap,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
