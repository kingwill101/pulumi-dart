// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_profile_assignment_properties.dart';

/// {@template pulumi_automanage_configuration_profile_hcrpassignment_args_doc}
/// The set of arguments for ConfigurationProfileHCRPAssignment.
/// {@endtemplate}
/// {@macro pulumi_automanage_configuration_profile_hcrpassignment_args_doc}
class const ConfigurationProfileHCRPAssignmentArgs({
  /// Name of the configuration profile assignment. Only default is supported.
  final pulumi.Input<String?>? configurationProfileAssignmentName,

  /// The name of the Arc machine.
  required final pulumi.Input<String> machineName,

  /// Properties of the configuration profile assignment.
  final pulumi.Input<ConfigurationProfileAssignmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationProfileAssignmentName': ?configurationProfileAssignmentName,
      'machineName': machineName,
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
      configurationProfileAssignmentName: pulumi.decodeOptionalInput(
        map['configurationProfileAssignmentName'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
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
