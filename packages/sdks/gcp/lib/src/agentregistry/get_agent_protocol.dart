// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_protocol_interface.dart';

class const GetAgentProtocol({
  /// The connection details for the Agent.
  required final pulumi.Input<List<GetAgentProtocolInterface>> interfaces,

  /// The version of the protocol, for example, the A2A Agent Card version.
  required final pulumi.Input<String> protocolVersion,

  /// The type of the protocol.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interfaces':
          pulumi.Input.mapInputValue<
            List<GetAgentProtocolInterface>,
            List<Map<String, dynamic>>
          >(
            interfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentProtocolInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocolVersion': protocolVersion,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interfaces: pulumi.decodeInput(
        map['interfaces'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentProtocolInterface.fromMap),
      ),
      protocolVersion: pulumi.decodeInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
