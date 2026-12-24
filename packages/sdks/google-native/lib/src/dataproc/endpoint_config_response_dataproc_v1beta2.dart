// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Endpoint config for this cluster
class const EndpointConfigResponseDataprocV1beta2({
  /// Optional. If true, enable http access to specific ports on the cluster from external sources. Defaults to false.
  required final pulumi.Input<bool> enableHttpPortAccess,

  /// The map of port descriptions to URLs. Will only be populated if enable_http_port_access is true.
  required final pulumi.Input<Map<String, String>> httpPorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableHttpPortAccess': enableHttpPortAccess,
      'httpPorts': httpPorts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHttpPortAccess: pulumi.decodeInput(
        map['enableHttpPortAccess'],
        pulumi.decodeBool,
      ),
      httpPorts: pulumi.decodeInput(
        map['httpPorts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
