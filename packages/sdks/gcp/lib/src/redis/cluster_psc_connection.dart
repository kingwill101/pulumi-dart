// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterPscConnection({
  /// Output only. The IP allocated on the consumer network for the PSC forwarding rule.
  final pulumi.Input<String?>? address,

  /// Output only. The URI of the consumer side forwarding rule. Example: projects/{projectNumOrId}/regions/us-east1/forwardingRules/{resourceId}.
  final pulumi.Input<String?>? forwardingRule,

  /// The consumer network where the IP address resides, in the form of projects/{projectId}/global/networks/{network_id}.
  final pulumi.Input<String?>? network,

  /// Output only. The consumer projectId where the forwarding rule is created from.
  final pulumi.Input<String?>? projectId,

  /// Output only. The PSC connection id of the forwarding rule connected to the service attachment.
  final pulumi.Input<String?>? pscConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'forwardingRule': ?forwardingRule,
      'network': ?network,
      'projectId': ?projectId,
      'pscConnectionId': ?pscConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      forwardingRule: pulumi.decodeOptionalInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      pscConnectionId: pulumi.decodeOptionalInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
