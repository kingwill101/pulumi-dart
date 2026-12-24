// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkDnsSrV({
  /// Defines the domain name used for the SRV record.
  final pulumi.Input<String?>? domain,

  /// Specifies the port number associated with the SRV record.
  final pulumi.Input<double?>? port,

  /// Sets the priority of the SRV record, influencing the selection order for clients.
  final pulumi.Input<double?>? priority,

  /// Defines the protocol (e.g., TCP or UDP) used for the SRV record.
  final pulumi.Input<String?>? protocol,

  /// Specifies the service name associated with the SRV record.
  final pulumi.Input<String?>? service,

  /// Indicates the target host name to contact for the specified service.
  final pulumi.Input<String?>? target,

  /// Sets the weight for load balancing among SRV records.
  final pulumi.Input<double?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'service': ?service,
      'target': ?target,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeNumber),
    );
  }
}
