// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerHost({
  /// Hostname to add
  required final pulumi.Input<String> host,

  /// IP address this hostname should resolve to.
  required final pulumi.Input<String> ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': host, 'ip': ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
    );
  }
}
