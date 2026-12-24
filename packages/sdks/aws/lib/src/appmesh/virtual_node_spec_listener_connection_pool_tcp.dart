// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNodeSpecListenerConnectionPoolTcp({
  /// Maximum number of outbound TCP connections Envoy can establish concurrently with all hosts in upstream cluster. Minimum value of `1`.
  required final pulumi.Input<int> maxConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxConnections': maxConnections};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConnections: pulumi.decodeInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
    );
  }
}
