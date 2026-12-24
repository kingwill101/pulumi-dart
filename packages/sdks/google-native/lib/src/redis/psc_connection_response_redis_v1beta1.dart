// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of consumer resources in a PSC connection.
class const PscConnectionResponseRedisV1beta1({
  /// The IP allocated on the consumer network for the PSC forwarding rule.
  required final pulumi.Input<String> address,

  /// The URI of the consumer side forwarding rule. Example: projects/{projectNumOrId}/regions/us-east1/forwardingRules/{resourceId}.
  required final pulumi.Input<String> forwardingRule,

  /// The consumer network where the IP address resides, in the form of projects/{project_id}/global/networks/{network_id}.
  required final pulumi.Input<String> network,

  /// The consumer project_id where the forwarding rule is created from.
  required final pulumi.Input<String> project,

  /// The PSC connection id of the forwarding rule connected to the service attachment.
  required final pulumi.Input<String> pscConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'forwardingRule': forwardingRule,
      'network': network,
      'project': project,
      'pscConnectionId': pscConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      forwardingRule: pulumi.decodeInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      pscConnectionId: pulumi.decodeInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
