// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maintenance_get_configuration_assignment_parent_args_doc}
/// Arguments for getConfigurationAssignmentParent.
/// {@endtemplate}
/// {@macro pulumi_maintenance_get_configuration_assignment_parent_args_doc}
class const GetConfigurationAssignmentParentArgs({
  /// The name of the ConfigurationAssignment
  required final pulumi.Input<String> configurationAssignmentName,

  /// Resource provider name
  required final pulumi.Input<String> providerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource name
  required final pulumi.Input<String> resourceName,

  /// Resource parent name
  required final pulumi.Input<String> resourceParentName,

  /// Resource parent type
  required final pulumi.Input<String> resourceParentType,

  /// Resource type
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationAssignmentName': configurationAssignmentName,
      'providerName': providerName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'resourceParentName': resourceParentName,
      'resourceParentType': resourceParentType,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationAssignmentName: pulumi.decodeInput(
        map['configurationAssignmentName'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceParentName: pulumi.decodeInput(
        map['resourceParentName'],
        pulumi.decodeString,
      ),
      resourceParentType: pulumi.decodeInput(
        map['resourceParentType'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
