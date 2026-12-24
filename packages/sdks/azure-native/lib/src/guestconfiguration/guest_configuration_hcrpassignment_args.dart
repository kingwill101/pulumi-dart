// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_configuration_assignment_properties.dart';

/// {@template pulumi_guestconfiguration_guest_configuration_hcrpassignment_args_doc}
/// The set of arguments for GuestConfigurationHCRPAssignment.
/// {@endtemplate}
/// {@macro pulumi_guestconfiguration_guest_configuration_hcrpassignment_args_doc}
class const GuestConfigurationHCRPAssignmentArgs({
  /// The guest configuration assignment name.
  final pulumi.Input<String?>? guestConfigurationAssignmentName,

  /// Region where the VM is located.
  final pulumi.Input<String?>? location,

  /// The name of the ARC machine.
  required final pulumi.Input<String> machineName,

  /// The guest configuration assignment name.
  required final pulumi.Input<String> name,

  /// Properties of the Guest configuration assignment.
  final pulumi.Input<GuestConfigurationAssignmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestConfigurationAssignmentName': ?guestConfigurationAssignmentName,
      'location': ?location,
      'machineName': machineName,
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GuestConfigurationAssignmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestConfigurationAssignmentName: pulumi.decodeOptionalInput(
        map['guestConfigurationAssignmentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GuestConfigurationAssignmentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
