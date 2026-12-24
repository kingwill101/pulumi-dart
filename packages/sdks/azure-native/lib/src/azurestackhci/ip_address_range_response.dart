// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP address range configuration.
class const IpAddressRangeResponse({
  /// End IP address.
  required final pulumi.Input<String> endIp,

  /// Start IP address.
  required final pulumi.Input<String> startIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endIp': endIp, 'startIp': startIp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIp: pulumi.decodeInput(map['endIp'], pulumi.decodeString),
      startIp: pulumi.decodeInput(map['startIp'], pulumi.decodeString),
    );
  }
}
