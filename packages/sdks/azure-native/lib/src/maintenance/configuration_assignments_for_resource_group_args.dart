// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_assignment_filter_properties.dart';

/// {@template pulumi_maintenance_configuration_assignments_for_resource_group_args_doc}
/// The set of arguments for ConfigurationAssignmentsForResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_maintenance_configuration_assignments_for_resource_group_args_doc}
class const ConfigurationAssignmentsForResourceGroupArgs({
  /// The name of the ConfigurationAssignment
  final pulumi.Input<String?>? configurationAssignmentName,

  /// Properties of the configuration assignment
  final pulumi.Input<ConfigurationAssignmentFilterProperties?>? filter,

  /// Location of the resource
  final pulumi.Input<String?>? location,

  /// The maintenance configuration Id
  final pulumi.Input<String?>? maintenanceConfigurationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The unique resourceId
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationAssignmentName': ?configurationAssignmentName,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationAssignmentFilterProperties,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationAssignmentName: pulumi.decodeOptionalInput(
        map['configurationAssignmentName'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ConfigurationAssignmentFilterProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceConfigurationId: pulumi.decodeOptionalInput(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
