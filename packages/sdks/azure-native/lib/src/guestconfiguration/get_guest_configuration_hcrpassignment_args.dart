// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_guestconfiguration_get_guest_configuration_hcrpassignment_args_doc}
/// Arguments for getGuestConfigurationHCRPAssignment.
/// {@endtemplate}
/// {@macro pulumi_guestconfiguration_get_guest_configuration_hcrpassignment_args_doc}
class const GetGuestConfigurationHCRPAssignmentArgs({
  /// The guest configuration assignment name.
  required final pulumi.Input<String> guestConfigurationAssignmentName,

  /// The name of the ARC machine.
  required final pulumi.Input<String> machineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestConfigurationAssignmentName': guestConfigurationAssignmentName,
      'machineName': machineName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestConfigurationAssignmentName: pulumi.decodeInput(
        map['guestConfigurationAssignmentName'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
