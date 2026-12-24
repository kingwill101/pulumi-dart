// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PacketMirroringFilter({
  /// IP CIDR ranges that apply as a filter on the source (ingress) or
  /// destination (egress) IP in the IP header. Only IPv4 is supported.
  final pulumi.Input<List<String>?>? cidrRanges,

  /// Direction of traffic to mirror.
  /// Default value is `BOTH`.
  /// Possible values are: `INGRESS`, `EGRESS`, `BOTH`.
  final pulumi.Input<String?>? direction,

  /// Possible IP protocols including tcp, udp, icmp and esp
  final pulumi.Input<List<String>?>? ipProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrRanges': ?cidrRanges,
      'direction': ?direction,
      'ipProtocols': ?ipProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrRanges: pulumi.decodeOptionalInput(
        map['cidrRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      ipProtocols: pulumi.decodeOptionalInput(
        map['ipProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
