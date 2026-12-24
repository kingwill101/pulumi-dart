// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TrafficMirrorSession resources.
class const TrafficMirrorSessionState({
  /// The ARN of the traffic mirror session.
  final pulumi.Input<String?>? arn,

  /// A description of the traffic mirror session.
  final pulumi.Input<String?>? description,

  /// ID of the source network interface. Not all network interfaces are eligible as mirror sources. On EC2 instances only nitro based instances support mirroring.
  final pulumi.Input<String?>? networkInterfaceId,

  /// The AWS account ID of the session owner.
  final pulumi.Input<String?>? ownerId,

  /// The number of bytes in each packet to mirror. These are bytes after the VXLAN header. Do not specify this parameter when you want to mirror the entire packet. To mirror a subset of the packet, set this to the length (in bytes) that you want to mirror.
  final pulumi.Input<int?>? packetLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The session number determines the order in which sessions are evaluated when an interface is used by multiple sessions. The first session with a matching filter is the one that mirrors the packets.
  final pulumi.Input<int?>? sessionNumber,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the traffic mirror filter to be used
  final pulumi.Input<String?>? trafficMirrorFilterId,

  /// ID of the traffic mirror target to be used
  final pulumi.Input<String?>? trafficMirrorTargetId,

  /// The VXLAN ID for the Traffic Mirror session. For more information about the VXLAN protocol, see RFC 7348. If you do not specify a VirtualNetworkId, an account-wide unique ID is chosen at random.
  final pulumi.Input<int?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'networkInterfaceId': ?networkInterfaceId,
      'ownerId': ?ownerId,
      'packetLength': ?packetLength,
      'region': ?region,
      'sessionNumber': ?sessionNumber,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'trafficMirrorFilterId': ?trafficMirrorFilterId,
      'trafficMirrorTargetId': ?trafficMirrorTargetId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      packetLength: pulumi.decodeOptionalInput(
        map['packetLength'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sessionNumber: pulumi.decodeOptionalInput(
        map['sessionNumber'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficMirrorFilterId: pulumi.decodeOptionalInput(
        map['trafficMirrorFilterId'],
        pulumi.decodeString,
      ),
      trafficMirrorTargetId: pulumi.decodeOptionalInput(
        map['trafficMirrorTargetId'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeInt,
      ),
    );
  }
}
