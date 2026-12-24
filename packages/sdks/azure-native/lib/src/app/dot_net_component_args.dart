// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dot_net_component_configuration_property.dart';
import 'dot_net_component_service_bind.dart';

/// {@template pulumi_app_dot_net_component_args_doc}
/// The set of arguments for DotNetComponent.
/// {@endtemplate}
/// {@macro pulumi_app_dot_net_component_args_doc}
class const DotNetComponentArgs({
  /// Type of the .NET Component.
  final pulumi.Input<dynamic>? componentType,

  /// List of .NET Components configuration properties
  final pulumi.Input<List<DotNetComponentConfigurationProperty>?>?
  configurations,

  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// Name of the .NET Component.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// List of .NET Components that are bound to the .NET component
  final pulumi.Input<List<DotNetComponentServiceBind>?>? serviceBinds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentType': ?componentType,
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DotNetComponentConfigurationProperty>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  DotNetComponentConfigurationProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environmentName': environmentName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'serviceBinds':
          ?pulumi.Input.mapOptionalInputValue<
            List<DotNetComponentServiceBind>,
            List<Map<String, dynamic>>
          >(
            serviceBinds,
            (value) =>
                pulumi.Input.encodeList<
                  DotNetComponentServiceBind,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentType: pulumi.decodeOptionalInput(
        map['componentType'],
        (value) => value,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DotNetComponentConfigurationProperty.fromMap,
        ),
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceBinds: pulumi.decodeOptionalInput(
        map['serviceBinds'],
        (value) =>
            pulumi.decodeObjectList(value, DotNetComponentServiceBind.fromMap),
      ),
    );
  }
}
