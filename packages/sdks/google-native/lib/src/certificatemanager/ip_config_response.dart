// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines IP configuration where this Certificate Map is serving.
class const IpConfigResponse({
  /// An external IP address.
  required final pulumi.Input<String> ipAddress,

  /// Ports.
  required final pulumi.Input<List<int>> ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ipAddress, 'ports': ports};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
