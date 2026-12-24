// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_configuration_assignment_configuration.dart';

/// {@template pulumi_policy_virtual_machine_configuration_assignment_virtual_machine_configuration_assignment_args_doc}
/// The set of arguments for VirtualMachineConfigurationAssignment.
/// {@endtemplate}
/// {@macro pulumi_policy_virtual_machine_configuration_assignment_virtual_machine_configuration_assignment_args_doc}
class const VirtualMachineConfigurationAssignmentArgs({
  /// A `configuration` block as defined below.
  required final pulumi.Input<
    VirtualMachineConfigurationAssignmentConfiguration
  >
  configuration,

  /// The Azure location where the Policy Virtual Machine Configuration Assignment should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Guest Configuration that will be assigned in this Guest Configuration Assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the Policy Virtual Machine which this Guest Configuration Assignment should apply to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            VirtualMachineConfigurationAssignmentConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'virtualMachineId': virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        VirtualMachineConfigurationAssignmentConfiguration.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
