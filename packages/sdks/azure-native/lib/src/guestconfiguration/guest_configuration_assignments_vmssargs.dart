// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_configuration_assignment_properties.dart';

/// {@template pulumi_guestconfiguration_guest_configuration_assignments_vmssargs_doc}
/// The set of arguments for GuestConfigurationAssignmentsVMSS.
/// {@endtemplate}
/// {@macro pulumi_guestconfiguration_guest_configuration_assignments_vmssargs_doc}
class const GuestConfigurationAssignmentsVMSSArgs({
  /// Region where the VM is located.
  final pulumi.Input<String?>? location,

  /// The guest configuration assignment name.
  final pulumi.Input<String?>? name,

  /// Properties of the Guest configuration assignment.
  final pulumi.Input<GuestConfigurationAssignmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual machine scale set.
  required final pulumi.Input<String> vmssName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GuestConfigurationAssignmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'vmssName': vmssName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GuestConfigurationAssignmentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmssName: pulumi.decodeInput(map['vmssName'], pulumi.decodeString),
    );
  }
}
