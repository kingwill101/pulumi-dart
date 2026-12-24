// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDeviceSubnetCapacity({
  /// Total number of assignable IPs in the subnet.
  final pulumi.Input<int?>? total,

  /// Number of assigned IPs in the subnet.
  final pulumi.Input<int?>? used,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'total': ?total, 'used': ?used};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      total: pulumi.decodeOptionalInput(map['total'], pulumi.decodeInt),
      used: pulumi.decodeOptionalInput(map['used'], pulumi.decodeInt),
    );
  }
}
