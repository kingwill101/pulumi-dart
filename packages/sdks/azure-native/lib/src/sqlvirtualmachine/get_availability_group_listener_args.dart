// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sqlvirtualmachine_get_availability_group_listener_args_doc}
/// Arguments for getAvailabilityGroupListener.
/// {@endtemplate}
/// {@macro pulumi_sqlvirtualmachine_get_availability_group_listener_args_doc}
class const GetAvailabilityGroupListenerArgs({
  /// Name of the availability group listener.
  required final pulumi.Input<String> availabilityGroupListenerName,

  /// The child resources to include in the response.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL virtual machine group.
  required final pulumi.Input<String> sqlVirtualMachineGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityGroupListenerName': availabilityGroupListenerName,
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'sqlVirtualMachineGroupName': sqlVirtualMachineGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityGroupListenerName: pulumi.decodeInput(
        map['availabilityGroupListenerName'],
        pulumi.decodeString,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlVirtualMachineGroupName: pulumi.decodeInput(
        map['sqlVirtualMachineGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
