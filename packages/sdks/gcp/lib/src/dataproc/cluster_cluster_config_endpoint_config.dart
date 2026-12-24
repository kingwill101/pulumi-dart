// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigEndpointConfig({
  /// The flag to enable http access to specific ports
  /// on the cluster from external sources (aka Component Gateway). Defaults to false.
  required final pulumi.Input<bool> enableHttpPortAccess,

  /// The map of port descriptions to URLs. Will only be populated if
  /// `enableHttpPortAccess` is true.
  final pulumi.Input<Map<String, String>?>? httpPorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableHttpPortAccess': enableHttpPortAccess,
      'httpPorts': ?httpPorts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHttpPortAccess: pulumi.decodeInput(
        map['enableHttpPortAccess'],
        pulumi.decodeBool,
      ),
      httpPorts: pulumi.decodeOptionalInput(
        map['httpPorts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
