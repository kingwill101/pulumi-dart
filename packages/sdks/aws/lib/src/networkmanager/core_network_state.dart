// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'core_network_edge.dart';
import 'core_network_segment.dart';

/// Input properties used for looking up and filtering CoreNetwork resources.
class const CoreNetworkState({
  /// Core Network ARN.
  final pulumi.Input<String?>? arn,

  /// Sets the base policy document for the core network. Refer to the [Core network policies documentation](https://docs.aws.amazon.com/network-manager/latest/cloudwan/cloudwan-policy-change-sets.html) for more information.
  final pulumi.Input<String?>? basePolicyDocument,

  /// List of regions to add to the base policy. The base policy created by setting the `createBasePolicy` argument to `true` requires one or more regions to be set in the `edge-locations`, `location` key. If `basePolicyRegions` is not specified, the region used in the base policy defaults to the region specified in the `provider` block.
  final pulumi.Input<List<String>?>? basePolicyRegions,

  /// Whether to create a base policy when a core network is created or updated. A base policy is created and set to `LIVE` to allow attachments to the core network (e.g. VPC Attachments) before applying a policy document provided using the `aws.networkmanager.CoreNetworkPolicyAttachment` resource. This base policy is needed if your core network does not have any `LIVE` policies and your policy document has static routes pointing to VPC attachments and you want to attach your VPCs to the core network before applying the desired policy document. Valid values are `true` or `false`. An example of this Pulumi snippet can be found above for VPC Attachment in a single region and for VPC Attachment multi-region. An example base policy is shown in the Base Policy Example section. This base policy is overridden with the policy that you specify in the `aws.networkmanager.CoreNetworkPolicyAttachment` resource.
  final pulumi.Input<bool?>? createBasePolicy,

  /// Timestamp when a core network was created.
  final pulumi.Input<String?>? createdAt,

  /// Description of the Core Network.
  final pulumi.Input<String?>? description,

  /// One or more blocks detailing the edges within a core network. Detailed below.
  final pulumi.Input<List<CoreNetworkEdge>?>? edges,

  /// ID of the global network that a core network will be a part of.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? globalNetworkId,

  /// One or more blocks detailing the segments within a core network. Detailed below.
  final pulumi.Input<List<CoreNetworkSegment>?>? segments,

  /// Current state of a core network.
  final pulumi.Input<String?>? state,

  /// Key-value tags for the Core Network. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'basePolicyDocument': ?basePolicyDocument,
      'basePolicyRegions': ?basePolicyRegions,
      'createBasePolicy': ?createBasePolicy,
      'createdAt': ?createdAt,
      'description': ?description,
      'edges':
          ?pulumi.Input.mapOptionalInputValue<
            List<CoreNetworkEdge>,
            List<Map<String, dynamic>>
          >(
            edges,
            (value) =>
                pulumi.Input.encodeList<CoreNetworkEdge, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'globalNetworkId': ?globalNetworkId,
      'segments':
          ?pulumi.Input.mapOptionalInputValue<
            List<CoreNetworkSegment>,
            List<Map<String, dynamic>>
          >(
            segments,
            (value) =>
                pulumi.Input.encodeList<
                  CoreNetworkSegment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      basePolicyDocument: pulumi.decodeOptionalInput(
        map['basePolicyDocument'],
        pulumi.decodeString,
      ),
      basePolicyRegions: pulumi.decodeOptionalInput(
        map['basePolicyRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createBasePolicy: pulumi.decodeOptionalInput(
        map['createBasePolicy'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      edges: pulumi.decodeOptionalInput(
        map['edges'],
        (value) => pulumi.decodeObjectList(value, CoreNetworkEdge.fromMap),
      ),
      globalNetworkId: pulumi.decodeOptionalInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      segments: pulumi.decodeOptionalInput(
        map['segments'],
        (value) => pulumi.decodeObjectList(value, CoreNetworkSegment.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
