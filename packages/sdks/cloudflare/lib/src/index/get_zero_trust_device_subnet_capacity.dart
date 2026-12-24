// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceSubnetCapacity({
  /// Total number of assignable IPs in the subnet.
  required final pulumi.Input<int> total,

  /// Number of assigned IPs in the subnet.
  required final pulumi.Input<int> used,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'total': total, 'used': used};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      total: pulumi.decodeInput(map['total'], pulumi.decodeInt),
      used: pulumi.decodeInput(map['used'], pulumi.decodeInt),
    );
  }
}
