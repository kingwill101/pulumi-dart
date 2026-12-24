// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'java_component_configuration_property.dart';
import 'java_component_properties_scale.dart';
import 'java_component_service_bind.dart';
import 'scg_route.dart';

/// Spring Cloud Gateway properties.
class const SpringCloudGatewayComponent({
  /// Type of the Java Component.
  /// Expected value is 'SpringCloudGateway'.
  required final pulumi.Input<String> componentType,

  /// List of Java Components configuration properties
  final pulumi.Input<List<JavaComponentConfigurationProperty>?>? configurations,

  /// Java component scaling configurations
  final pulumi.Input<JavaComponentPropertiesScale?>? scale,

  /// List of Java Components that are bound to the Java component
  final pulumi.Input<List<JavaComponentServiceBind>?>? serviceBinds,

  /// Gateway route definition
  final pulumi.Input<List<ScgRoute>?>? springCloudGatewayRoutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentType': componentType,
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<JavaComponentConfigurationProperty>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  JavaComponentConfigurationProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scale':
          ?pulumi.Input.mapOptionalInputValue<
            JavaComponentPropertiesScale,
            Map<String, dynamic>
          >(scale, (value) => value.toMap()),
      'serviceBinds':
          ?pulumi.Input.mapOptionalInputValue<
            List<JavaComponentServiceBind>,
            List<Map<String, dynamic>>
          >(
            serviceBinds,
            (value) =>
                pulumi.Input.encodeList<
                  JavaComponentServiceBind,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'springCloudGatewayRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScgRoute>,
            List<Map<String, dynamic>>
          >(
            springCloudGatewayRoutes,
            (value) => pulumi.Input.encodeList<ScgRoute, Map<String, dynamic>>(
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
          JavaComponentConfigurationProperty.fromMap,
        ),
      ),
      scale: pulumi.decodeOptionalObjectInput(
        map['scale'],
        JavaComponentPropertiesScale.fromMap,
      ),
      serviceBinds: pulumi.decodeOptionalInput(
        map['serviceBinds'],
        (value) =>
            pulumi.decodeObjectList(value, JavaComponentServiceBind.fromMap),
      ),
      springCloudGatewayRoutes: pulumi.decodeOptionalInput(
        map['springCloudGatewayRoutes'],
        (value) => pulumi.decodeObjectList(value, ScgRoute.fromMap),
      ),
    );
  }
}
