// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_api_route_response.dart';
import 'gateway_route_config_open_api_properties_response.dart';

/// API route config of the Spring Cloud Gateway
class GatewayRouteConfigPropertiesResponse {
  /// The resource Id of the Azure Spring Apps app, required unless route defines `uri`.
  final pulumi.Input<String?>? appResourceId;

  /// To modify the request before sending it to the target endpoint, or the received response in app level.
  final pulumi.Input<List<String>?>? filters;

  /// OpenAPI properties of Spring Cloud Gateway route config.
  final pulumi.Input<GatewayRouteConfigOpenApiPropertiesResponse?>? openApi;

  /// A number of conditions to evaluate a route for each request in app level. Each predicate may be evaluated against request headers and parameter values. All of the predicates associated with a route must evaluate to true for the route to be matched to the request.
  final pulumi.Input<List<String>?>? predicates;

  /// Protocol of routed Azure Spring Apps applications.
  final pulumi.Input<String?>? protocol;

  /// State of the Spring Cloud Gateway route config.
  final pulumi.Input<String> provisioningState;

  /// Array of API routes, each route contains properties such as `title`, `uri`, `ssoEnabled`, `predicates`, `filters`.
  final pulumi.Input<List<GatewayApiRouteResponse>?>? routes;

  /// Enable Single Sign-On in app level.
  final pulumi.Input<bool?>? ssoEnabled;

  /// Creates a new [GatewayRouteConfigPropertiesResponse].
  /// [appResourceId] The resource Id of the Azure Spring Apps app, required unless route defines `uri`.
  /// [filters] To modify the request before sending it to the target endpoint, or the received response in app level.
  /// [openApi] OpenAPI properties of Spring Cloud Gateway route config.
  /// [predicates] A number of conditions to evaluate a route for each request in app level. Each predicate may be evaluated against request headers and parameter values. All of the predicates associated with a route must evaluate to true for the route to be matched to the request.
  /// [protocol] Protocol of routed Azure Spring Apps applications.
  /// [provisioningState] State of the Spring Cloud Gateway route config.
  /// [routes] Array of API routes, each route contains properties such as `title`, `uri`, `ssoEnabled`, `predicates`, `filters`.
  /// [ssoEnabled] Enable Single Sign-On in app level.
  new({
    this.appResourceId,
    this.filters,
    this.openApi,
    this.predicates,
    pulumi.Input<String?>? protocol,
    required this.provisioningState,
    this.routes,
    this.ssoEnabled,
  }) : protocol = protocol ?? pulumi.Input.fromValue('HTTP');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appResourceId': ?appResourceId,
      'filters': ?filters,
      'openApi':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteConfigOpenApiPropertiesResponse,
            Map<String, dynamic>
          >(openApi, (value) => value.toMap()),
      'predicates': ?predicates,
      'protocol': ?protocol,
      'provisioningState': provisioningState,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayApiRouteResponse>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayApiRouteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ssoEnabled': ?ssoEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appResourceId: pulumi.decodeOptionalInput(
        map['appResourceId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      openApi: pulumi.decodeOptionalObjectInput(
        map['openApi'],
        GatewayRouteConfigOpenApiPropertiesResponse.fromMap,
      ),
      predicates: pulumi.decodeOptionalInput(
        map['predicates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, GatewayApiRouteResponse.fromMap),
      ),
      ssoEnabled: pulumi.decodeOptionalInput(
        map['ssoEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
