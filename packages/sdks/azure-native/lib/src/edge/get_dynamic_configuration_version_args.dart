// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_dynamic_configuration_version_args_doc}
/// Arguments for getDynamicConfigurationVersion.
/// {@endtemplate}
/// {@macro pulumi_edge_get_dynamic_configuration_version_args_doc}
class const GetDynamicConfigurationVersionArgs({
  /// Name of the Configuration
  required final pulumi.Input<String> configurationName,

  /// Name of the dynamic configuration
  required final pulumi.Input<String> dynamicConfigurationName,

  /// The name of the DynamicConfigurationVersion
  required final pulumi.Input<String> dynamicConfigurationVersionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'dynamicConfigurationName': dynamicConfigurationName,
      'dynamicConfigurationVersionName': dynamicConfigurationVersionName,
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
      dynamicConfigurationVersionName: pulumi.decodeInput(
        map['dynamicConfigurationVersionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
