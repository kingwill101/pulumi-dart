// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devtestlab_list_virtual_machine_applicable_schedules_args_doc}
/// Arguments for listVirtualMachineApplicableSchedules.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_list_virtual_machine_applicable_schedules_args_doc}
class const ListVirtualMachineApplicableSchedulesArgs({
  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The name of the virtual machine.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labName': labName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
