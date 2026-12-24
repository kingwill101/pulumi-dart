// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_dynamic_configuration_args_doc}
/// Arguments for getDynamicConfiguration.
/// {@endtemplate}
/// {@macro pulumi_edge_get_dynamic_configuration_args_doc}
class const GetDynamicConfigurationArgs({
  /// Name of the Configuration
  required final pulumi.Input<String> configurationName,

  /// Name of the dynamic configuration
  required final pulumi.Input<String> dynamicConfigurationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'dynamicConfigurationName': dynamicConfigurationName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
