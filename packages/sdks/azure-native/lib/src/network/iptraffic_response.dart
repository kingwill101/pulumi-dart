// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP traffic information.
class const IPTrafficResponse({
  /// List of destination IP addresses of the traffic..
  required final pulumi.Input<List<String>> destinationIps,

  /// The destination ports of the traffic.
  required final pulumi.Input<List<String>> destinationPorts,
  required final pulumi.Input<List<String>> protocols,

  /// List of source IP addresses of the traffic..
  required final pulumi.Input<List<String>> sourceIps,

  /// The source ports of the traffic.
  required final pulumi.Input<List<String>> sourcePorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationIps': destinationIps,
      'destinationPorts': destinationPorts,
      'protocols': protocols,
      'sourceIps': sourceIps,
      'sourcePorts': sourcePorts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationIps: pulumi.decodeInput(
        map['destinationIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPorts: pulumi.decodeInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceIps: pulumi.decodeInput(
        map['sourceIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourcePorts: pulumi.decodeInput(
        map['sourcePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
