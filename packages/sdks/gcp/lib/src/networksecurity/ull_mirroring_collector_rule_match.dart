// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UllMirroringCollectorRuleMatch({
  /// Direction of traffic to match. When unset, matches any direction.
  /// Possible values:
  /// INGRESS: Traffic inbound to the capture point.
  /// EGRESS: Traffic outbound from the capture point.
  final pulumi.Input<String?>? direction,

  /// Destination IP ranges to match. When unset, matches any destination IP
  /// range.
  final pulumi.Input<List<String>?>? dstIpRanges,

  /// IP protocols to match. When unset, matches any IP protocol.
  /// Examples: "tcp", "udp", "icmp". If unset, matches any IP protocol.
  final pulumi.Input<List<String>?>? ipProtocols,

  /// Primary IP ranges to match (for the capture point).
  /// When unset, matches any primary IP.
  final pulumi.Input<List<String>?>? primaryIpRanges,

  /// Source IP ranges to match. When unset, matches any source IP range.
  final pulumi.Input<List<String>?>? srcIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'dstIpRanges': ?dstIpRanges,
      'ipProtocols': ?ipProtocols,
      'primaryIpRanges': ?primaryIpRanges,
      'srcIpRanges': ?srcIpRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      dstIpRanges: pulumi.decodeOptionalInput(
        map['dstIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipProtocols: pulumi.decodeOptionalInput(
        map['ipProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      primaryIpRanges: pulumi.decodeOptionalInput(
        map['primaryIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcIpRanges: pulumi.decodeOptionalInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
