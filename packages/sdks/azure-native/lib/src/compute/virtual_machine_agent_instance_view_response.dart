// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status_response.dart';
import 'virtual_machine_extension_handler_instance_view_response.dart';

/// The instance view of the VM Agent running on the virtual machine.
class const VirtualMachineAgentInstanceViewResponse({
  /// The virtual machine extension handler instance view.
  final pulumi.Input<List<VirtualMachineExtensionHandlerInstanceViewResponse>?>?
  extensionHandlers,

  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? statuses,

  /// The VM Agent full version.
  final pulumi.Input<String?>? vmAgentVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionHandlers':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineExtensionHandlerInstanceViewResponse>,
            List<Map<String, dynamic>>
          >(
            extensionHandlers,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineExtensionHandlerInstanceViewResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmAgentVersion': ?vmAgentVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionHandlers: pulumi.decodeOptionalInput(
        map['extensionHandlers'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineExtensionHandlerInstanceViewResponse.fromMap,
        ),
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
      vmAgentVersion: pulumi.decodeOptionalInput(
        map['vmAgentVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
