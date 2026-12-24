// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status_response.dart';

/// The instance view of the VM Config Agent running on the virtual machine.
class const VirtualMachineConfigAgentInstanceViewResponse({
  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? statuses,

  /// The VM Config Agent full version.
  final pulumi.Input<String?>? vmConfigAgentVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'vmConfigAgentVersion': ?vmConfigAgentVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
      vmConfigAgentVersion: pulumi.decodeOptionalInput(
        map['vmConfigAgentVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
