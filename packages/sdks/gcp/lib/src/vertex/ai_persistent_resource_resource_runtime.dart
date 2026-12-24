// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiPersistentResourceResourceRuntime({
  /// (Output)
  /// URIs for user to connect to the Cluster.
  /// Example:
  /// {
  /// "RAY_HEAD_NODE_INTERNAL_IP": "head-node-IP:10001"
  /// "RAY_DASHBOARD_URI": "ray-dashboard-address:8888"
  /// }
  final pulumi.Input<Map<String, String>?>? accessUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessUris': ?accessUris};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessUris: pulumi.decodeOptionalInput(
        map['accessUris'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
