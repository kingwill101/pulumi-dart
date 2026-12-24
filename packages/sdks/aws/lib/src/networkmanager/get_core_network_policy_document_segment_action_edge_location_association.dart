// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkPolicyDocumentSegmentActionEdgeLocationAssociation({
  /// AWS Region code for the first edge location in the association (e.g., `us-east-1`).
  required final pulumi.Input<String> edgeLocation,

  /// AWS Region code for the second edge location in the association (e.g., `us-west-2`).
  required final pulumi.Input<String> peerEdgeLocation,

  /// Set of routing policy names to apply to this edge location pair.
  required final pulumi.Input<List<String>> routingPolicyNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeLocation': edgeLocation,
      'peerEdgeLocation': peerEdgeLocation,
      'routingPolicyNames': routingPolicyNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeLocation: pulumi.decodeInput(
        map['edgeLocation'],
        pulumi.decodeString,
      ),
      peerEdgeLocation: pulumi.decodeInput(
        map['peerEdgeLocation'],
        pulumi.decodeString,
      ),
      routingPolicyNames: pulumi.decodeInput(
        map['routingPolicyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
