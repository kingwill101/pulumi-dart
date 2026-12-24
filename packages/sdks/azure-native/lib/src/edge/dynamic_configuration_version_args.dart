// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_configuration_version_properties.dart';

/// {@template pulumi_edge_dynamic_configuration_version_args_doc}
/// The set of arguments for DynamicConfigurationVersion.
/// {@endtemplate}
/// {@macro pulumi_edge_dynamic_configuration_version_args_doc}
class const DynamicConfigurationVersionArgs({
  /// Name of the Configuration
  required final pulumi.Input<String> configurationName,

  /// Name of the dynamic configuration
  required final pulumi.Input<String> dynamicConfigurationName,

  /// The name of the DynamicConfigurationVersion
  final pulumi.Input<String?>? dynamicConfigurationVersionName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<DynamicConfigurationVersionProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'dynamicConfigurationName': dynamicConfigurationName,
      'dynamicConfigurationVersionName': ?dynamicConfigurationVersionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DynamicConfigurationVersionProperties,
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
      dynamicConfigurationName: pulumi.decodeInput(
        map['dynamicConfigurationName'],
        pulumi.decodeString,
      ),
      dynamicConfigurationVersionName: pulumi.decodeOptionalInput(
        map['dynamicConfigurationVersionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DynamicConfigurationVersionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
