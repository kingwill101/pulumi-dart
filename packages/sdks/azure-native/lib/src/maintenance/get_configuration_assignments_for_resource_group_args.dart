// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maintenance_get_configuration_assignments_for_resource_group_args_doc}
/// Arguments for getConfigurationAssignmentsForResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_maintenance_get_configuration_assignments_for_resource_group_args_doc}
class const GetConfigurationAssignmentsForResourceGroupArgs({
  /// The name of the ConfigurationAssignment
  required final pulumi.Input<String> configurationAssignmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationAssignmentName': configurationAssignmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationAssignmentName: pulumi.decodeInput(
        map['configurationAssignmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
