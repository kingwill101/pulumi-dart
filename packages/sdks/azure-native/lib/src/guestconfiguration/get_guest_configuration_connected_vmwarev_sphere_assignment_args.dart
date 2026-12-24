// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_guestconfiguration_get_guest_configuration_connected_vmwarev_sphere_assignment_args_doc}
/// Arguments for getGuestConfigurationConnectedVMwarevSphereAssignment.
/// {@endtemplate}
/// {@macro pulumi_guestconfiguration_get_guest_configuration_connected_vmwarev_sphere_assignment_args_doc}
class const GetGuestConfigurationConnectedVMwarevSphereAssignmentArgs({
  /// The guest configuration assignment name.
  required final pulumi.Input<String> guestConfigurationAssignmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual machine.
  required final pulumi.Input<String> vmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestConfigurationAssignmentName': guestConfigurationAssignmentName,
      'resourceGroupName': resourceGroupName,
      'vmName': vmName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestConfigurationAssignmentName: pulumi.decodeInput(
        map['guestConfigurationAssignmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmName: pulumi.decodeInput(map['vmName'], pulumi.decodeString),
    );
  }
}
