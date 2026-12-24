// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'java_component_configuration_property_response.dart';
import 'java_component_ingress_response.dart';
import 'java_component_properties_response_scale.dart';
import 'java_component_service_bind_response.dart';
import 'scg_route_response.dart';

/// Spring Cloud Gateway properties.
class const SpringCloudGatewayComponentResponse({
  /// Type of the Java Component.
  /// Expected value is 'SpringCloudGateway'.
  required final pulumi.Input<String> componentType,

  /// List of Java Components configuration properties
  final pulumi.Input<List<JavaComponentConfigurationPropertyResponse>?>?
  configurations,

  /// Java Component Ingress configurations.
  final pulumi.Input<JavaComponentIngressResponse?>? ingress,

  /// Provisioning state of the Java Component.
  required final pulumi.Input<String> provisioningState,

  /// Java component scaling configurations
  final pulumi.Input<JavaComponentPropertiesResponseScale?>? scale,

  /// List of Java Components that are bound to the Java component
  final pulumi.Input<List<JavaComponentServiceBindResponse>?>? serviceBinds,

  /// Gateway route definition
  final pulumi.Input<List<ScgRouteResponse>?>? springCloudGatewayRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentType': componentType,
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<JavaComponentConfigurationPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  JavaComponentConfigurationPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            JavaComponentIngressResponse,
            Map<String, dynamic>
          >(ingress, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'scale':
          ?pulumi.Input.mapOptionalInputValue<
            JavaComponentPropertiesResponseScale,
            Map<String, dynamic>
          >(scale, (value) => value.toMap()),
      'serviceBinds':
          ?pulumi.Input.mapOptionalInputValue<
            List<JavaComponentServiceBindResponse>,
            List<Map<String, dynamic>>
          >(
            serviceBinds,
            (value) =>
                pulumi.Input.encodeList<
                  JavaComponentServiceBindResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'springCloudGatewayRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScgRouteResponse>,
            List<Map<String, dynamic>>
          >(
            springCloudGatewayRoutes,
            (value) =>
                pulumi.Input.encodeList<ScgRouteResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentType: pulumi.decodeInput(
        map['componentType'],
        pulumi.decodeString,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          JavaComponentConfigurationPropertyResponse.fromMap,
        ),
      ),
      ingress: pulumi.decodeOptionalObjectInput(
        map['ingress'],
        JavaComponentIngressResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scale: pulumi.decodeOptionalObjectInput(
        map['scale'],
        JavaComponentPropertiesResponseScale.fromMap,
      ),
      serviceBinds: pulumi.decodeOptionalInput(
        map['serviceBinds'],
        (value) => pulumi.decodeObjectList(
          value,
          JavaComponentServiceBindResponse.fromMap,
        ),
      ),
      springCloudGatewayRoutes: pulumi.decodeOptionalInput(
        map['springCloudGatewayRoutes'],
        (value) => pulumi.decodeObjectList(value, ScgRouteResponse.fromMap),
      ),
    );
  }
}
