// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterPscConnection({
  /// Output only. The IP allocated on the consumer network for the PSC forwarding rule.
  required final pulumi.Input<String> address,

  /// Output only. The URI of the consumer side forwarding rule. Example: projects/{projectNumOrId}/regions/us-east1/forwardingRules/{resourceId}.
  required final pulumi.Input<String> forwardingRule,

  /// The consumer network where the IP address resides, in the form of projects/{projectId}/global/networks/{network_id}.
  required final pulumi.Input<String> network,

  /// Output only. The consumer projectId where the forwarding rule is created from.
  required final pulumi.Input<String> projectId,

  /// Output only. The PSC connection id of the forwarding rule connected to the service attachment.
  required final pulumi.Input<String> pscConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'forwardingRule': forwardingRule,
      'network': network,
      'projectId': projectId,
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
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      pscConnectionId: pulumi.decodeInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
