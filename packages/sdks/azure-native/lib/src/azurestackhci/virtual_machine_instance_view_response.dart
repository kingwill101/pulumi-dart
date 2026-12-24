// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_config_agent_instance_view_response.dart';

/// The instance view of a virtual machine.
class const VirtualMachineInstanceViewResponse({
  /// The VM Config Agent running on the virtual machine.
  final pulumi.Input<VirtualMachineConfigAgentInstanceViewResponse?>? vmAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vmAgent':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineConfigAgentInstanceViewResponse,
            Map<String, dynamic>
          >(vmAgent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vmAgent: pulumi.decodeOptionalObjectInput(
        map['vmAgent'],
        VirtualMachineConfigAgentInstanceViewResponse.fromMap,
      ),
    );
  }
}
