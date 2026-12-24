// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_guestconfiguration_get_guest_configuration_assignments_vmssargs_doc}
/// Arguments for getGuestConfigurationAssignmentsVMSS.
/// {@endtemplate}
/// {@macro pulumi_guestconfiguration_get_guest_configuration_assignments_vmssargs_doc}
class const GetGuestConfigurationAssignmentsVMSSArgs({
  /// The guest configuration assignment name.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual machine scale set.
  required final pulumi.Input<String> vmssName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'vmssName': vmssName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmssName: pulumi.decodeInput(map['vmssName'], pulumi.decodeString),
    );
  }
}
