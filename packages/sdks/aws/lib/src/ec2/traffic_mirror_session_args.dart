// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_traffic_mirror_session_traffic_mirror_session_args_doc}
/// The set of arguments for TrafficMirrorSession.
/// {@endtemplate}
/// {@macro pulumi_ec2_traffic_mirror_session_traffic_mirror_session_args_doc}
class const TrafficMirrorSessionArgs({
  /// A description of the traffic mirror session.
  final pulumi.Input<String?>? description,

  /// ID of the source network interface. Not all network interfaces are eligible as mirror sources. On EC2 instances only nitro based instances support mirroring.
  required final pulumi.Input<String> networkInterfaceId,

  /// The number of bytes in each packet to mirror. These are bytes after the VXLAN header. Do not specify this parameter when you want to mirror the entire packet. To mirror a subset of the packet, set this to the length (in bytes) that you want to mirror.
  final pulumi.Input<int?>? packetLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The session number determines the order in which sessions are evaluated when an interface is used by multiple sessions. The first session with a matching filter is the one that mirrors the packets.
  required final pulumi.Input<int> sessionNumber,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the traffic mirror filter to be used
  required final pulumi.Input<String> trafficMirrorFilterId,

  /// ID of the traffic mirror target to be used
  required final pulumi.Input<String> trafficMirrorTargetId,

  /// The VXLAN ID for the Traffic Mirror session. For more information about the VXLAN protocol, see RFC 7348. If you do not specify a VirtualNetworkId, an account-wide unique ID is chosen at random.
  final pulumi.Input<int?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'networkInterfaceId': networkInterfaceId,
      'packetLength': ?packetLength,
      'region': ?region,
      'sessionNumber': sessionNumber,
      'tags': ?tags,
      'trafficMirrorFilterId': trafficMirrorFilterId,
      'trafficMirrorTargetId': trafficMirrorTargetId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      packetLength: pulumi.decodeOptionalInput(
        map['packetLength'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sessionNumber: pulumi.decodeInput(map['sessionNumber'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficMirrorFilterId: pulumi.decodeInput(
        map['trafficMirrorFilterId'],
        pulumi.decodeString,
      ),
      trafficMirrorTargetId: pulumi.decodeInput(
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
