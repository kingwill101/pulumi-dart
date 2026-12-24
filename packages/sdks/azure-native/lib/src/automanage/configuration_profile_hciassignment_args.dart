// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_profile_assignment_properties.dart';

/// {@template pulumi_automanage_configuration_profile_hciassignment_args_doc}
/// The set of arguments for ConfigurationProfileHCIAssignment.
/// {@endtemplate}
/// {@macro pulumi_automanage_configuration_profile_hciassignment_args_doc}
class const ConfigurationProfileHCIAssignmentArgs({
  /// The name of the Arc machine.
  required final pulumi.Input<String> clusterName,

  /// Name of the configuration profile assignment. Only default is supported.
  final pulumi.Input<String?>? configurationProfileAssignmentName,

  /// Properties of the configuration profile assignment.
  final pulumi.Input<ConfigurationProfileAssignmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'configurationProfileAssignmentName': ?configurationProfileAssignmentName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationProfileAssignmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      configurationProfileAssignmentName: pulumi.decodeOptionalInput(
        map['configurationProfileAssignmentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConfigurationProfileAssignmentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
