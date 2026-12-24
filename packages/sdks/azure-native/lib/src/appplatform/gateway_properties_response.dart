import 'package:pulumi/pulumi.dart' as pulumi;

import 'apm_reference_response.dart';
import 'gateway_api_metadata_properties_response.dart';
import 'gateway_cors_properties_response.dart';
import 'gateway_instance_response.dart';
import 'gateway_local_response_cache_per_instance_properties_response.dart';
import 'gateway_local_response_cache_per_route_properties_response.dart';
import 'gateway_operator_properties_response.dart';
import 'gateway_properties_response_client_auth.dart';
import 'gateway_properties_response_environment_variables.dart';
import 'gateway_resource_requests_response.dart';
import 'sso_properties_response.dart';

/// Spring Cloud Gateway properties payload
class GatewayPropertiesResponse {
  /// Collection of addons for Spring Cloud Gateway
  final pulumi.Input<Map<String, dynamic>?>? addonConfigs;

  /// API metadata property for Spring Cloud Gateway
  final pulumi.Input<GatewayApiMetadataPropertiesResponse?>?
  apiMetadataProperties;

  /// Collection of APM type used in Spring Cloud Gateway
  final pulumi.Input<List<String>?>? apmTypes;

  /// Collection of ApmReferences in service level
  final pulumi.Input<List<ApmReferenceResponse>?>? apms;

  /// Client-Certification Authentication.
  final pulumi.Input<GatewayPropertiesResponseClientAuth?>? clientAuth;

  /// Cross-Origin Resource Sharing property
  final pulumi.Input<GatewayCorsPropertiesResponse?>? corsProperties;

  /// Environment variables of Spring Cloud Gateway
  final pulumi.Input<GatewayPropertiesResponseEnvironmentVariables?>?
  environmentVariables;

  /// Indicate if only https is allowed.
  final pulumi.Input<bool?>? httpsOnly;

  /// Collection of instances belong to Spring Cloud Gateway.
  final pulumi.Input<List<GatewayInstanceResponse>> instances;

  /// Properties of the Spring Cloud Gateway Operator.
  final pulumi.Input<GatewayOperatorPropertiesResponse> operatorProperties;

  /// State of the Spring Cloud Gateway.
  final pulumi.Input<String> provisioningState;

  /// Indicates whether the Spring Cloud Gateway exposes endpoint.
  final pulumi.Input<bool?>? public;

  /// The requested resource quantity for required CPU and Memory.
  final pulumi.Input<GatewayResourceRequestsResponse?>? resourceRequests;

  /// The properties to configure different types of response cache for Spring Cloud Gateway.
  final pulumi.Input<dynamic>? responseCacheProperties;

  /// Single sign-on related configuration
  final pulumi.Input<SsoPropertiesResponse?>? ssoProperties;

  /// URL of the Spring Cloud Gateway, exposed when 'public' is true.
  final pulumi.Input<String> url;

  /// Creates a new [GatewayPropertiesResponse].
  /// [addonConfigs] Collection of addons for Spring Cloud Gateway
  /// [apiMetadataProperties] API metadata property for Spring Cloud Gateway
  /// [apmTypes] Collection of APM type used in Spring Cloud Gateway
  /// [apms] Collection of ApmReferences in service level
  /// [clientAuth] Client-Certification Authentication.
  /// [corsProperties] Cross-Origin Resource Sharing property
  /// [environmentVariables] Environment variables of Spring Cloud Gateway
  /// [httpsOnly] Indicate if only https is allowed.
  /// [instances] Collection of instances belong to Spring Cloud Gateway.
  /// [operatorProperties] Properties of the Spring Cloud Gateway Operator.
  /// [provisioningState] State of the Spring Cloud Gateway.
  /// [public] Indicates whether the Spring Cloud Gateway exposes endpoint.
  /// [resourceRequests] The requested resource quantity for required CPU and Memory.
  /// [responseCacheProperties] The properties to configure different types of response cache for Spring Cloud Gateway.
  /// [ssoProperties] Single sign-on related configuration
  /// [url] URL of the Spring Cloud Gateway, exposed when 'public' is true.
  new({
    this.addonConfigs,
    this.apiMetadataProperties,
    this.apmTypes,
    this.apms,
    this.clientAuth,
    this.corsProperties,
    this.environmentVariables,
    pulumi.Input<bool?>? httpsOnly,
    required this.instances,
    required this.operatorProperties,
    required this.provisioningState,
    pulumi.Input<bool?>? public,
    this.resourceRequests,
    this.responseCacheProperties,
    this.ssoProperties,
    required this.url,
  }) : httpsOnly = httpsOnly ?? pulumi.Input.fromValue(false),
       public = public ?? pulumi.Input.fromValue(false);

  /// Typed view of [responseCacheProperties].
  pulumi.Output<GatewayPropertiesResponseResponseCachePropertiesUnion?>?
  get responseCachePropertiesValue => switch (responseCacheProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        GatewayPropertiesResponseResponseCachePropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : GatewayPropertiesResponseResponseCachePropertiesUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonConfigs': ?addonConfigs,
      'apiMetadataProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayApiMetadataPropertiesResponse,
            Map<String, dynamic>
          >(apiMetadataProperties, (value) => value.toMap()),
      'apmTypes': ?apmTypes,
      'apms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApmReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            apms,
            (value) =>
                pulumi.Input.encodeList<
                  ApmReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientAuth':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayPropertiesResponseClientAuth,
            Map<String, dynamic>
          >(clientAuth, (value) => value.toMap()),
      'corsProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayCorsPropertiesResponse,
            Map<String, dynamic>
          >(corsProperties, (value) => value.toMap()),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayPropertiesResponseEnvironmentVariables,
            Map<String, dynamic>
          >(environmentVariables, (value) => value.toMap()),
      'httpsOnly': ?httpsOnly,
      'instances':
          pulumi.Input.mapInputValue<
            List<GatewayInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operatorProperties':
          pulumi.Input.mapInputValue<
            GatewayOperatorPropertiesResponse,
            Map<String, dynamic>
          >(operatorProperties, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'public': ?public,
      'resourceRequests':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayResourceRequestsResponse,
            Map<String, dynamic>
          >(resourceRequests, (value) => value.toMap()),
      'responseCacheProperties': ?responseCacheProperties,
      'ssoProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SsoPropertiesResponse,
            Map<String, dynamic>
          >(ssoProperties, (value) => value.toMap()),
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonConfigs: pulumi.decodeOptionalInput(
        map['addonConfigs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      apiMetadataProperties: pulumi.decodeOptionalObjectInput(
        map['apiMetadataProperties'],
        GatewayApiMetadataPropertiesResponse.fromMap,
      ),
      apmTypes: pulumi.decodeOptionalInput(
        map['apmTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      apms: pulumi.decodeOptionalInput(
        map['apms'],
        (value) => pulumi.decodeObjectList(value, ApmReferenceResponse.fromMap),
      ),
      clientAuth: pulumi.decodeOptionalObjectInput(
        map['clientAuth'],
        GatewayPropertiesResponseClientAuth.fromMap,
      ),
      corsProperties: pulumi.decodeOptionalObjectInput(
        map['corsProperties'],
        GatewayCorsPropertiesResponse.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalObjectInput(
        map['environmentVariables'],
        GatewayPropertiesResponseEnvironmentVariables.fromMap,
      ),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      instances: pulumi.decodeInput(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, GatewayInstanceResponse.fromMap),
      ),
      operatorProperties: pulumi.decodeObjectInput(
        map['operatorProperties'],
        GatewayOperatorPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      public: pulumi.decodeOptionalInput(map['public'], pulumi.decodeBool),
      resourceRequests: pulumi.decodeOptionalObjectInput(
        map['resourceRequests'],
        GatewayResourceRequestsResponse.fromMap,
      ),
      responseCacheProperties: pulumi.decodeOptionalInput(
        map['responseCacheProperties'],
        (value) => value,
      ),
      ssoProperties: pulumi.decodeOptionalObjectInput(
        map['ssoProperties'],
        SsoPropertiesResponse.fromMap,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'responseCacheType' wire property.
sealed class GatewayPropertiesResponseResponseCachePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GatewayPropertiesResponseResponseCachePropertiesUnion item => item,
    GatewayLocalResponseCachePerInstancePropertiesResponse item =>
      GatewayPropertiesResponseResponseCachePropertiesUnionAsGatewayLocalResponseCachePerInstancePropertiesResponse(
        item,
      ),
    GatewayLocalResponseCachePerRoutePropertiesResponse item =>
      GatewayPropertiesResponseResponseCachePropertiesUnionAsGatewayLocalResponseCachePerRoutePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GatewayPropertiesResponseResponseCachePropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GatewayPropertiesResponseResponseCachePropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['responseCacheType']) {
    'LocalCachePerInstance' =>
      GatewayPropertiesResponseResponseCachePropertiesUnionAsGatewayLocalResponseCachePerInstancePropertiesResponse(
        GatewayLocalResponseCachePerInstancePropertiesResponse.fromMap(map),
      ),
    'LocalCachePerRoute' =>
      GatewayPropertiesResponseResponseCachePropertiesUnionAsGatewayLocalResponseCachePerRoutePropertiesResponse(
        GatewayLocalResponseCachePerRoutePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GatewayPropertiesResponseResponseCachePropertiesUnion discriminator',
    ),
  };
}

final class const GatewayPropertiesResponseResponseCachePropertiesUnionAsGatewayLocalResponseCachePerInstancePropertiesResponse(
  final GatewayLocalResponseCachePerInstancePropertiesResponse value,
) extends GatewayPropertiesResponseResponseCachePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'responseCacheType': 'LocalCachePerInstance',
    ...value.toMap(),
  };
}

final class const GatewayPropertiesResponseResponseCachePropertiesUnionAsGatewayLocalResponseCachePerRoutePropertiesResponse(
  final GatewayLocalResponseCachePerRoutePropertiesResponse value,
) extends GatewayPropertiesResponseResponseCachePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'responseCacheType': 'LocalCachePerRoute',
    ...value.toMap(),
  };
}
