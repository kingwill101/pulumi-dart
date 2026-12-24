// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UptimeCheckConfigHttpCheckPingConfig({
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
