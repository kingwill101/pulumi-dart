// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_disk_details_response.dart';

/// Agent details.
class const AgentDetailsResponse({
  /// The Id of the agent running on the server.
  required final pulumi.Input<String> agentId,

  /// The machine BIOS Id.
  required final pulumi.Input<String> biosId,

  /// The disks.
  required final pulumi.Input<List<AgentDiskDetailsResponse>> disks,

  /// The machine FQDN.
  required final pulumi.Input<String> fqdn,

  /// The Id of the machine to which the agent is registered.
  required final pulumi.Input<String> machineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'biosId': biosId,
      'disks':
          pulumi.Input.mapInputValue<
            List<AgentDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  AgentDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fqdn': fqdn,
      'machineId': machineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      biosId: pulumi.decodeInput(map['biosId'], pulumi.decodeString),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) =>
            pulumi.decodeObjectList(value, AgentDiskDetailsResponse.fromMap),
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      machineId: pulumi.decodeInput(map['machineId'], pulumi.decodeString),
    );
  }
}
