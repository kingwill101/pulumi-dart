// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MulticastDomainActivationTrafficSpec({
  /// Aggregated egress Packet-Per-Second for all multicast groups in the domain
  /// in this zone.
  final pulumi.Input<String?>? aggrEgressPps,

  /// Aggregated ingress Packet-Per-Second for all multicast groups in the domain
  /// in this zone. Default to (aggregated_egress_pps /
  /// max_per_group_subscribers) * 2.
  final pulumi.Input<String?>? aggrIngressPps,

  /// Average packet size (Default to 512 bytes).
  final pulumi.Input<int?>? avgPacketSize,

  /// Maximum ingress Packet-Per-Second for a single multicast group in this
  /// zone. Default to aggregatedIngressPps / 2.
  final pulumi.Input<String?>? maxPerGroupIngressPps,

  /// Maximum number of subscribers for a single multicast group in this zone.
  /// Default to max(50, aggregatedEgressPps / aggregated_ingress_pps).
  final pulumi.Input<String?>? maxPerGroupSubscribers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggrEgressPps': ?aggrEgressPps,
      'aggrIngressPps': ?aggrIngressPps,
      'avgPacketSize': ?avgPacketSize,
      'maxPerGroupIngressPps': ?maxPerGroupIngressPps,
      'maxPerGroupSubscribers': ?maxPerGroupSubscribers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggrEgressPps: pulumi.decodeOptionalInput(
        map['aggrEgressPps'],
        pulumi.decodeString,
      ),
      aggrIngressPps: pulumi.decodeOptionalInput(
        map['aggrIngressPps'],
        pulumi.decodeString,
      ),
      avgPacketSize: pulumi.decodeOptionalInput(
        map['avgPacketSize'],
        pulumi.decodeInt,
      ),
      maxPerGroupIngressPps: pulumi.decodeOptionalInput(
        map['maxPerGroupIngressPps'],
        pulumi.decodeString,
      ),
      maxPerGroupSubscribers: pulumi.decodeOptionalInput(
        map['maxPerGroupSubscribers'],
        pulumi.decodeString,
      ),
    );
  }
}
