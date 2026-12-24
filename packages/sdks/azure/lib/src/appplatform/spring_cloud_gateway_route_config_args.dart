// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_gateway_route_config_open_api.dart';
import 'spring_cloud_gateway_route_config_route.dart';

/// {@template pulumi_appplatform_spring_cloud_gateway_route_config_spring_cloud_gateway_route_config_args_doc}
/// The set of arguments for SpringCloudGatewayRouteConfig.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_gateway_route_config_spring_cloud_gateway_route_config_args_doc}
class const SpringCloudGatewayRouteConfigArgs({
  /// Specifies a list of filters which are used to modify the request before sending it to the target endpoint, or the received response in app level.
  final pulumi.Input<List<String>?>? filters,

  /// The name which should be used for this Spring Cloud Gateway Route Config. Changing this forces a new Spring Cloud Gateway Route Config to be created.
  final pulumi.Input<String?>? name,

  /// One or more `openApi` blocks as defined below.
  final pulumi.Input<SpringCloudGatewayRouteConfigOpenApi?>? openApi,

  /// Specifies a list of conditions to evaluate a route for each request in app level. Each predicate may be evaluated against request headers and parameter values. All of the predicates associated with a route must evaluate to true for the route to be matched to the request.
  final pulumi.Input<List<String>?>? predicates,

  /// Specifies the protocol of routed Spring Cloud App. Allowed values are `HTTP` and `HTTPS`.
  ///
  /// &gt; **Note:** You likely want to use `HTTPS` in a production environment, since `HTTP` offers no encryption.
  required final pulumi.Input<String> protocol,

  /// One or more `route` blocks as defined below.
  final pulumi.Input<List<SpringCloudGatewayRouteConfigRoute>?>? routes,

  /// The ID of the Spring Cloud App.
  final pulumi.Input<String?>? springCloudAppId,

  /// The ID of the Spring Cloud Gateway. Changing this forces a new Spring Cloud Gateway Route Config to be created.
  required final pulumi.Input<String> springCloudGatewayId,

  /// Should the sso validation be enabled in app level?
  final pulumi.Input<bool?>? ssoValidationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?filters,
      'name': ?name,
      'openApi':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudGatewayRouteConfigOpenApi,
            Map<String, dynamic>
          >(openApi, (value) => value.toMap()),
      'predicates': ?predicates,
      'protocol': protocol,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringCloudGatewayRouteConfigRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  SpringCloudGatewayRouteConfigRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'springCloudAppId': ?springCloudAppId,
      'springCloudGatewayId': springCloudGatewayId,
      'ssoValidationEnabled': ?ssoValidationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openApi: pulumi.decodeOptionalObjectInput(
        map['openApi'],
        SpringCloudGatewayRouteConfigOpenApi.fromMap,
      ),
      predicates: pulumi.decodeOptionalInput(
        map['predicates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringCloudGatewayRouteConfigRoute.fromMap,
        ),
      ),
      springCloudAppId: pulumi.decodeOptionalInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
      springCloudGatewayId: pulumi.decodeInput(
        map['springCloudGatewayId'],
        pulumi.decodeString,
      ),
      ssoValidationEnabled: pulumi.decodeOptionalInput(
        map['ssoValidationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
