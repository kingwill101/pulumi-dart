// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'packet_mirroring_filter_response.dart';
import 'packet_mirroring_forwarding_rule_info_response.dart';
import 'packet_mirroring_mirrored_resource_info_response.dart';
import 'packet_mirroring_network_info_response.dart';

/// Result data returned by getPacketMirroring.
class const GetPacketMirroringResult({
  /// The Forwarding Rule resource of type loadBalancingScheme=INTERNAL that will be used as collector for mirrored traffic. The specified forwarding rule must have isMirroringCollector set to true.
  final PacketMirroringForwardingRuleInfoResponse? collectorIlb,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Indicates whether or not this packet mirroring takes effect. If set to FALSE, this packet mirroring policy will not be enforced on the network. The default is TRUE.
  final String? enable,

  /// Filter for mirrored traffic. If unspecified, all traffic is mirrored.
  final PacketMirroringFilterResponse? filter,

  /// Type of the resource. Always compute#packetMirroring for packet mirrorings.
  final String? kind,

  /// PacketMirroring mirroredResourceInfos. MirroredResourceInfo specifies a set of mirrored VM instances, subnetworks and/or tags for which traffic from/to all VM instances will be mirrored.
  final PacketMirroringMirroredResourceInfoResponse? mirroredResources,

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Specifies the mirrored VPC network. Only packets in this network will be mirrored. All mirrored VMs should have a NIC in the given network. All mirrored subnetworks should belong to the given network.
  final PacketMirroringNetworkInfoResponse? network,

  /// The priority of applying this configuration. Priority is used to break ties in cases where there is more than one matching rule. In the case of two rules that apply for a given Instance, the one with the lowest-numbered priority value wins. Default value is 1000. Valid range is 0 through 65535.
  final int? priority,

  /// URI of the region where the packetMirroring resides.
  final String? region,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectorIlb': ?collectorIlb?.toMap(),
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'enable': ?enable,
      'filter': ?filter?.toMap(),
      'kind': ?kind,
      'mirroredResources': ?mirroredResources?.toMap(),
      'name': ?name,
      'network': ?network?.toMap(),
      'priority': ?priority,
      'region': ?region,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectorIlb: pulumi.decodeNullableObject(
        map['collectorIlb'],
        PacketMirroringForwardingRuleInfoResponse.fromMap,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptional(map['enable'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        PacketMirroringFilterResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      mirroredResources: pulumi.decodeNullableObject(
        map['mirroredResources'],
        PacketMirroringMirroredResourceInfoResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeNullableObject(
        map['network'],
        PacketMirroringNetworkInfoResponse.fromMap,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
    );
  }
}
