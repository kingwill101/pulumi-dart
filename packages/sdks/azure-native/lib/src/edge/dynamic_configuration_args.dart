// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_configuration_properties.dart';

/// {@template pulumi_edge_dynamic_configuration_args_doc}
/// The set of arguments for DynamicConfiguration.
/// {@endtemplate}
/// {@macro pulumi_edge_dynamic_configuration_args_doc}
class const DynamicConfigurationArgs({
  /// Name of the Configuration
  required final pulumi.Input<String> configurationName,

  /// Name of the dynamic configuration
  final pulumi.Input<String?>? dynamicConfigurationName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<DynamicConfigurationProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'dynamicConfigurationName': ?dynamicConfigurationName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DynamicConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      dynamicConfigurationName: pulumi.decodeOptionalInput(
        map['dynamicConfigurationName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DynamicConfigurationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
