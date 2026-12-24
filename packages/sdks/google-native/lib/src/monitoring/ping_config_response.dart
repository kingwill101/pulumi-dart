// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information involved in sending ICMP pings alongside public HTTP/TCP checks. For HTTP, the pings are performed for each part of the redirect chain.
class const PingConfigResponse({
  /// Number of ICMP pings. A maximum of 3 ICMP pings is currently supported.
  required final pulumi.Input<int> pingsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pingsCount': pingsCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pingsCount: pulumi.decodeInput(map['pingsCount'], pulumi.decodeInt),
    );
  }
}
