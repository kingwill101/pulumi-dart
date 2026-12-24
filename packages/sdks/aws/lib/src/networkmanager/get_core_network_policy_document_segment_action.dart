// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_segment_action_edge_location_association.dart';
import 'get_core_network_policy_document_segment_action_via.dart';
import 'get_core_network_policy_document_segment_action_when_sent_to.dart';

class const GetCoreNetworkPolicyDocumentSegmentAction({
  /// Action to take for the chosen segment. Valid values: `create-route`, `share`, `send-via`, `send-to`, and `associate-routing-policy` (available in policy version `2025.11` and later).
  required final pulumi.Input<String> action,

  /// User-defined string describing the segment action.
  final pulumi.Input<String?>? description,

  /// List of strings containing CIDRs. You can define the IPv4 and IPv6 CIDR notation for each AWS Region. For example, `10.1.0.0/16` or `2001:db8::/56`. This is an array of CIDR notation strings.
  final pulumi.Input<List<String>?>? destinationCidrBlocks,

  /// List of strings. Valid values include `["blackhole"]` or a list of attachment IDs.
  final pulumi.Input<List<String>?>? destinations,

  /// Associates routing policies with specific edge location pairs. Available in policy version `2025.11` and later. Detailed below.
  final pulumi.Input<
    GetCoreNetworkPolicyDocumentSegmentActionEdgeLocationAssociation?
  >?
  edgeLocationAssociation,

  /// String. When `action` is `share`, a `mode` value of `attachment-route` places the attachment and return routes in each of the `shareWith` segments. When `action` is `send-via`, indicates the mode used for packets. Valid values: `attachment-route`, `single-hop`, `dual-hop`.
  final pulumi.Input<String?>? mode,

  /// List of routing policy names to apply to segment sharing. The routing policies control how routes are propagated between the shared segments. Only applicable when `action` is `share`. Available in policy version `2025.11` and later.
  final pulumi.Input<List<String>?>? routingPolicyNames,

  /// Name of the segment.
  required final pulumi.Input<String> segment,

  /// Set subtraction of segments to not share with.
  final pulumi.Input<List<String>?>? shareWithExcepts,

  /// List of strings to share with. Must be a substring is all segments. Valid values include: `["*"]` or `["&lt;segment-names&gt;"]`.
  final pulumi.Input<List<String>?>? shareWiths,

  /// Network function groups and any edge overrides associated with the action. Detailed below.
  final pulumi.Input<GetCoreNetworkPolicyDocumentSegmentActionVia?>? via,

  /// Destination segments for the `send-via` or `send-to` `action`. Detailed below.
  final pulumi.Input<GetCoreNetworkPolicyDocumentSegmentActionWhenSentTo?>?
  whenSentTo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': ?description,
      'destinationCidrBlocks': ?destinationCidrBlocks,
      'destinations': ?destinations,
      'edgeLocationAssociation':
          ?pulumi.Input.mapOptionalInputValue<
            GetCoreNetworkPolicyDocumentSegmentActionEdgeLocationAssociation,
            Map<String, dynamic>
          >(edgeLocationAssociation, (value) => value.toMap()),
      'mode': ?mode,
      'routingPolicyNames': ?routingPolicyNames,
      'segment': segment,
      'shareWithExcepts': ?shareWithExcepts,
      'shareWiths': ?shareWiths,
      'via':
          ?pulumi.Input.mapOptionalInputValue<
            GetCoreNetworkPolicyDocumentSegmentActionVia,
            Map<String, dynamic>
          >(via, (value) => value.toMap()),
      'whenSentTo':
          ?pulumi.Input.mapOptionalInputValue<
            GetCoreNetworkPolicyDocumentSegmentActionWhenSentTo,
            Map<String, dynamic>
          >(whenSentTo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationCidrBlocks: pulumi.decodeOptionalInput(
        map['destinationCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      edgeLocationAssociation: pulumi.decodeOptionalObjectInput(
        map['edgeLocationAssociation'],
        GetCoreNetworkPolicyDocumentSegmentActionEdgeLocationAssociation
            .fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      routingPolicyNames: pulumi.decodeOptionalInput(
        map['routingPolicyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      segment: pulumi.decodeInput(map['segment'], pulumi.decodeString),
      shareWithExcepts: pulumi.decodeOptionalInput(
        map['shareWithExcepts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shareWiths: pulumi.decodeOptionalInput(
        map['shareWiths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      via: pulumi.decodeOptionalObjectInput(
        map['via'],
        GetCoreNetworkPolicyDocumentSegmentActionVia.fromMap,
      ),
      whenSentTo: pulumi.decodeOptionalObjectInput(
        map['whenSentTo'],
        GetCoreNetworkPolicyDocumentSegmentActionWhenSentTo.fromMap,
      ),
    );
  }
}
