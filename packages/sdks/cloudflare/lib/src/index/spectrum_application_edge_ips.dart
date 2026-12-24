// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpectrumApplicationEdgeIps({
  /// For `type: dynamic`: The IP versions supported for inbound connections on Spectrum anycast IPs.
  /// Available values: "all", "ipv4", "ipv6".
  final pulumi.Input<String?>? connectivity,

  /// For `type: static`: The array of customer owned IPs we broadcast via anycast for this hostname and application.
  final pulumi.Input<List<String>?>? ips,

  /// For `type: dynamic`: The type of edge IP configuration specified. Dynamically allocated edge IPs use Spectrum anycast IPs in accordance with the connectivity you specify. Only valid with CNAME DNS names.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectivity': ?connectivity,
      'ips': ?ips,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectivity: pulumi.decodeOptionalInput(
        map['connectivity'],
        pulumi.decodeString,
      ),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
