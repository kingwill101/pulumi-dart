// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DaemonEndpoint contains information about a single Daemon endpoint.
class const DaemonEndpoint({
  /// Port number of the given endpoint.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'Port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(port: pulumi.decodeInput(map['Port'], pulumi.decodeInt));
  }
}
