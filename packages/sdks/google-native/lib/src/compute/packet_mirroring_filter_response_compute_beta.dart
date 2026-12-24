// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PacketMirroringFilterResponseComputeBeta({
  /// IP CIDR ranges that apply as filter on the source (ingress) or destination (egress) IP in the IP header. Only IPv4 is supported. If no ranges are specified, all traffic that matches the specified IPProtocols is mirrored. If neither cidrRanges nor IPProtocols is specified, all traffic is mirrored.
  required final pulumi.Input<List<String>> cidrRanges,

  /// Direction of traffic to mirror, either INGRESS, EGRESS, or BOTH. The default is BOTH.
  required final pulumi.Input<String> direction,

  /// Protocols that apply as filter on mirrored traffic. If no protocols are specified, all traffic that matches the specified CIDR ranges is mirrored. If neither cidrRanges nor IPProtocols is specified, all traffic is mirrored.
  required final pulumi.Input<List<String>> ipProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrRanges': cidrRanges,
      'direction': direction,
      'ipProtocols': ipProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrRanges: pulumi.decodeInput(
        map['cidrRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      ipProtocols: pulumi.decodeInput(
        map['ipProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
