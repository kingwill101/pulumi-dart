// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devtestlab_get_virtual_machine_schedule_args_doc}
/// Arguments for getVirtualMachineSchedule.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_get_virtual_machine_schedule_args_doc}
class const GetVirtualMachineScheduleArgs({
  /// Specify the $expand query. Example: 'properties($select=status)'
  final pulumi.Input<String?>? expand,

  /// labs
  required final pulumi.Input<String> labName,

  /// The name of the Schedule
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// virtualmachines
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'labName': labName,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'virtualMachineName': virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
