// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentAgentAliasRoutingConfiguration({
  /// Version of the agent with which the alias is associated.
  required final pulumi.Input<String> agentVersion,

  /// ARN of the Provisioned Throughput assigned to the agent alias.
  required final pulumi.Input<String> provisionedThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': agentVersion,
      'provisionedThroughput': provisionedThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      provisionedThroughput: pulumi.decodeInput(
        map['provisionedThroughput'],
        pulumi.decodeString,
      ),
    );
  }
}
