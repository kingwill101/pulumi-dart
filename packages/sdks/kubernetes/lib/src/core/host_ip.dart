// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HostIP represents a single IP address allocated to the host.
class const HostIP({
  /// IP is the IP address assigned to the host
  required final pulumi.Input<String> ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ip': ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(ip: pulumi.decodeInput(map['ip'], pulumi.decodeString));
  }
}
