// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_systemcenter_virtual_machine_manager_virtual_machine_instance_guest_agent_virtual_machine_manager_virtual_machine_instance_guest_agent_args_doc}
/// The set of arguments for VirtualMachineManagerVirtualMachineInstanceGuestAgent.
/// {@endtemplate}
/// {@macro pulumi_systemcenter_virtual_machine_manager_virtual_machine_instance_guest_agent_virtual_machine_manager_virtual_machine_instance_guest_agent_args_doc}
class const VirtualMachineManagerVirtualMachineInstanceGuestAgentArgs({
  /// The password that is used to connect to the System Center Virtual Machine Manager Virtual Machine Instance Guest Agent. Changing this forces a new resource to be created.
  required final pulumi.Input<String> password,

  /// The provisioning action that is used to define the different types of operations for the System Center Virtual Machine Manager Virtual Machine Instance Guest Agent. Possible values are `install`, `repair` and `uninstall`. Defaults to `install`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? provisioningAction,

  /// The ID of the Hybrid Compute Machine where this System Center Virtual Machine Manager Virtual Machine Instance Guest Agent is stored. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scopedResourceId,

  /// The username that is used to connect to the System Center Virtual Machine Manager Virtual Machine Instance Guest Agent. Changing this forces a new resource to be created.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'provisioningAction': ?provisioningAction,
      'scopedResourceId': scopedResourceId,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      provisioningAction: pulumi.decodeOptionalInput(
        map['provisioningAction'],
        pulumi.decodeString,
      ),
      scopedResourceId: pulumi.decodeInput(
        map['scopedResourceId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
