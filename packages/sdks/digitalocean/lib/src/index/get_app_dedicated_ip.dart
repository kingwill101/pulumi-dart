// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppDedicatedIp({
  /// The ID of the dedicated egress IP.
  required final pulumi.Input<String> id,

  /// The IP address of the dedicated egress IP.
  required final pulumi.Input<String> ip,

  /// The status of the dedicated egress IP.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'ip': ip, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
