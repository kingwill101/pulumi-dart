// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_route_config_properties.dart';

/// {@template pulumi_appplatform_gateway_route_config_args_doc}
/// The set of arguments for GatewayRouteConfig.
/// {@endtemplate}
/// {@macro pulumi_appplatform_gateway_route_config_args_doc}
class const GatewayRouteConfigArgs({
  /// The name of Spring Cloud Gateway.
  required final pulumi.Input<String> gatewayName,

  /// API route config of the Spring Cloud Gateway
  final pulumi.Input<GatewayRouteConfigProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Spring Cloud Gateway route config.
  final pulumi.Input<String?>? routeConfigName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayName': gatewayName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayRouteConfigProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'routeConfigName': ?routeConfigName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GatewayRouteConfigProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeConfigName: pulumi.decodeOptionalInput(
        map['routeConfigName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
