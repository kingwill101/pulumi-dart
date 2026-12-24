// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_profile_assignment_properties.dart';

/// {@template pulumi_automanage_configuration_profile_assignment_args_doc}
/// The set of arguments for ConfigurationProfileAssignment.
/// {@endtemplate}
/// {@macro pulumi_automanage_configuration_profile_assignment_args_doc}
class const ConfigurationProfileAssignmentArgs({
  /// Name of the configuration profile assignment. Only default is supported.
  final pulumi.Input<String?>? configurationProfileAssignmentName,

  /// Properties of the configuration profile assignment.
  final pulumi.Input<ConfigurationProfileAssignmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual machine.
  required final pulumi.Input<String> vmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationProfileAssignmentName': ?configurationProfileAssignmentName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationProfileAssignmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'vmName': vmName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      vmName: pulumi.decodeInput(map['vmName'], pulumi.decodeString),
    );
  }
}
