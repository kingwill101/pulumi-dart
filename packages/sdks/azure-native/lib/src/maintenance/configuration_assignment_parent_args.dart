// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_assignment_filter_properties.dart';

/// {@template pulumi_maintenance_configuration_assignment_parent_args_doc}
/// The set of arguments for ConfigurationAssignmentParent.
/// {@endtemplate}
/// {@macro pulumi_maintenance_configuration_assignment_parent_args_doc}
class const ConfigurationAssignmentParentArgs({
  /// The name of the ConfigurationAssignment
  final pulumi.Input<String?>? configurationAssignmentName,

  /// Properties of the configuration assignment
  final pulumi.Input<ConfigurationAssignmentFilterProperties?>? filter,

  /// Location of the resource
  final pulumi.Input<String?>? location,

  /// The maintenance configuration Id
  final pulumi.Input<String?>? maintenanceConfigurationId,

  /// Resource provider name
  required final pulumi.Input<String> providerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The unique resourceId
  final pulumi.Input<String?>? resourceId,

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
      'configurationAssignmentName': ?configurationAssignmentName,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationAssignmentFilterProperties,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'providerName': providerName,
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
      'resourceName': resourceName,
      'resourceParentName': resourceParentName,
      'resourceParentType': resourceParentType,
      'resourceType': resourceType,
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
      providerName: pulumi.decodeInput(
        map['providerName'],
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
