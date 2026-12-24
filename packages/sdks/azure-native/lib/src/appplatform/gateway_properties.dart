import 'package:pulumi/pulumi.dart' as pulumi;

import 'apm_reference.dart';
import 'gateway_api_metadata_properties.dart';
import 'gateway_cors_properties.dart';
import 'gateway_local_response_cache_per_instance_properties.dart';
import 'gateway_local_response_cache_per_route_properties.dart';
import 'gateway_properties_client_auth.dart';
import 'gateway_properties_environment_variables.dart';
import 'gateway_resource_requests.dart';
import 'sso_properties.dart';

/// Spring Cloud Gateway properties payload
class GatewayProperties {
  /// Collection of addons for Spring Cloud Gateway
  final pulumi.Input<Map<String, dynamic>?>? addonConfigs;

  /// API metadata property for Spring Cloud Gateway
  final pulumi.Input<GatewayApiMetadataProperties?>? apiMetadataProperties;

  /// Collection of APM type used in Spring Cloud Gateway
  final pulumi.Input<List<dynamic>?>? apmTypes;

  /// Collection of ApmReferences in service level
  final pulumi.Input<List<ApmReference>?>? apms;

  /// Client-Certification Authentication.
  final pulumi.Input<GatewayPropertiesClientAuth?>? clientAuth;

  /// Cross-Origin Resource Sharing property
  final pulumi.Input<GatewayCorsProperties?>? corsProperties;

  /// Environment variables of Spring Cloud Gateway
  final pulumi.Input<GatewayPropertiesEnvironmentVariables?>?
  environmentVariables;

  /// Indicate if only https is allowed.
  final pulumi.Input<bool?>? httpsOnly;

  /// Indicates whether the Spring Cloud Gateway exposes endpoint.
  final pulumi.Input<bool?>? public;

  /// The requested resource quantity for required CPU and Memory.
  final pulumi.Input<GatewayResourceRequests?>? resourceRequests;

  /// The properties to configure different types of response cache for Spring Cloud Gateway.
  final pulumi.Input<dynamic>? responseCacheProperties;

  /// Single sign-on related configuration
  final pulumi.Input<SsoProperties?>? ssoProperties;

  /// Creates a new [GatewayProperties].
  /// [addonConfigs] Collection of addons for Spring Cloud Gateway
  /// [apiMetadataProperties] API metadata property for Spring Cloud Gateway
  /// [apmTypes] Collection of APM type used in Spring Cloud Gateway
  /// [apms] Collection of ApmReferences in service level
  /// [clientAuth] Client-Certification Authentication.
  /// [corsProperties] Cross-Origin Resource Sharing property
  /// [environmentVariables] Environment variables of Spring Cloud Gateway
  /// [httpsOnly] Indicate if only https is allowed.
  /// [public] Indicates whether the Spring Cloud Gateway exposes endpoint.
  /// [resourceRequests] The requested resource quantity for required CPU and Memory.
  /// [responseCacheProperties] The properties to configure different types of response cache for Spring Cloud Gateway.
  /// [ssoProperties] Single sign-on related configuration
  new({
    this.addonConfigs,
    this.apiMetadataProperties,
    this.apmTypes,
    this.apms,
    this.clientAuth,
    this.corsProperties,
    this.environmentVariables,
    pulumi.Input<bool?>? httpsOnly,
    pulumi.Input<bool?>? public,
    this.resourceRequests,
    this.responseCacheProperties,
    this.ssoProperties,
  }) : httpsOnly = httpsOnly ?? pulumi.Input.fromValue(false),
       public = public ?? pulumi.Input.fromValue(false);

  /// Typed view of [responseCacheProperties].
  pulumi.Output<GatewayPropertiesResponseCachePropertiesUnion?>?
  get responseCachePropertiesValue => switch (responseCacheProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GatewayPropertiesResponseCachePropertiesUnion?>(
        input,
        (value) => value == null
            ? null
            : GatewayPropertiesResponseCachePropertiesUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonConfigs': ?addonConfigs,
      'apiMetadataProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayApiMetadataProperties,
            Map<String, dynamic>
          >(apiMetadataProperties, (value) => value.toMap()),
      'apmTypes': ?apmTypes,
      'apms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApmReference>,
            List<Map<String, dynamic>>
          >(
            apms,
            (value) =>
                pulumi.Input.encodeList<ApmReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'clientAuth':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayPropertiesClientAuth,
            Map<String, dynamic>
          >(clientAuth, (value) => value.toMap()),
      'corsProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayCorsProperties,
            Map<String, dynamic>
          >(corsProperties, (value) => value.toMap()),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayPropertiesEnvironmentVariables,
            Map<String, dynamic>
          >(environmentVariables, (value) => value.toMap()),
      'httpsOnly': ?httpsOnly,
      'public': ?public,
      'resourceRequests':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayResourceRequests,
            Map<String, dynamic>
          >(resourceRequests, (value) => value.toMap()),
      'responseCacheProperties': ?responseCacheProperties,
      'ssoProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SsoProperties,
            Map<String, dynamic>
          >(ssoProperties, (value) => value.toMap()),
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
        GatewayApiMetadataProperties.fromMap,
      ),
      apmTypes: pulumi.decodeOptionalInput(
        map['apmTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      apms: pulumi.decodeOptionalInput(
        map['apms'],
        (value) => pulumi.decodeObjectList(value, ApmReference.fromMap),
      ),
      clientAuth: pulumi.decodeOptionalObjectInput(
        map['clientAuth'],
        GatewayPropertiesClientAuth.fromMap,
      ),
      corsProperties: pulumi.decodeOptionalObjectInput(
        map['corsProperties'],
        GatewayCorsProperties.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalObjectInput(
        map['environmentVariables'],
        GatewayPropertiesEnvironmentVariables.fromMap,
      ),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      public: pulumi.decodeOptionalInput(map['public'], pulumi.decodeBool),
      resourceRequests: pulumi.decodeOptionalObjectInput(
        map['resourceRequests'],
        GatewayResourceRequests.fromMap,
      ),
      responseCacheProperties: pulumi.decodeOptionalInput(
        map['responseCacheProperties'],
        (value) => value,
      ),
      ssoProperties: pulumi.decodeOptionalObjectInput(
        map['ssoProperties'],
        SsoProperties.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'responseCacheType' wire property.
sealed class GatewayPropertiesResponseCachePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GatewayPropertiesResponseCachePropertiesUnion item => item,
    GatewayLocalResponseCachePerInstanceProperties item =>
      GatewayPropertiesResponseCachePropertiesUnionAsGatewayLocalResponseCachePerInstanceProperties(
        item,
      ),
    GatewayLocalResponseCachePerRouteProperties item =>
      GatewayPropertiesResponseCachePropertiesUnionAsGatewayLocalResponseCachePerRouteProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GatewayPropertiesResponseCachePropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GatewayPropertiesResponseCachePropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['responseCacheType']) {
    'LocalCachePerInstance' =>
      GatewayPropertiesResponseCachePropertiesUnionAsGatewayLocalResponseCachePerInstanceProperties(
        GatewayLocalResponseCachePerInstanceProperties.fromMap(map),
      ),
    'LocalCachePerRoute' =>
      GatewayPropertiesResponseCachePropertiesUnionAsGatewayLocalResponseCachePerRouteProperties(
        GatewayLocalResponseCachePerRouteProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GatewayPropertiesResponseCachePropertiesUnion discriminator',
    ),
  };
}

final class const GatewayPropertiesResponseCachePropertiesUnionAsGatewayLocalResponseCachePerInstanceProperties(
  final GatewayLocalResponseCachePerInstanceProperties value,
) extends GatewayPropertiesResponseCachePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'responseCacheType': 'LocalCachePerInstance',
    ...value.toMap(),
  };
}

final class const GatewayPropertiesResponseCachePropertiesUnionAsGatewayLocalResponseCachePerRouteProperties(
  final GatewayLocalResponseCachePerRouteProperties value,
) extends GatewayPropertiesResponseCachePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'responseCacheType': 'LocalCachePerRoute',
    ...value.toMap(),
  };
}
