// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpectrumApplicationEdgeIps({
  /// For `type: dynamic`: The IP versions supported for inbound connections on Spectrum anycast IPs.
  /// Available values: "all", "ipv4", "ipv6".
  required final pulumi.Input<String> connectivity,

  /// For `type: static`: The array of customer owned IPs we broadcast via anycast for this hostname and application.
  required final pulumi.Input<List<String>> ips,

  /// For `type: dynamic`: The type of edge IP configuration specified. Dynamically allocated edge IPs use Spectrum anycast IPs in accordance with the connectivity you specify. Only valid with CNAME DNS names.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectivity': connectivity,
      'ips': ips,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectivity: pulumi.decodeInput(
        map['connectivity'],
        pulumi.decodeString,
      ),
      ips: pulumi.decodeInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
