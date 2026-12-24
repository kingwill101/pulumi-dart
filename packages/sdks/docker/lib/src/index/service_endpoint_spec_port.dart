// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceEndpointSpecPort({
  /// A random name for the port
  final pulumi.Input<String?>? name,

  /// Represents the protocol of a port: `tcp`, `udp` or `sctp`. Defaults to `tcp`.
  final pulumi.Input<String?>? protocol,

  /// Represents the mode in which the port is to be published: 'ingress' or 'host'. Defaults to `ingress`.
  final pulumi.Input<String?>? publishMode,

  /// The port on the swarm hosts
  final pulumi.Input<int?>? publishedPort,

  /// The port inside the container
  required final pulumi.Input<int> targetPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'protocol': ?protocol,
      'publishMode': ?publishMode,
      'publishedPort': ?publishedPort,
      'targetPort': targetPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      publishMode: pulumi.decodeOptionalInput(
        map['publishMode'],
        pulumi.decodeString,
      ),
      publishedPort: pulumi.decodeOptionalInput(
        map['publishedPort'],
        pulumi.decodeInt,
      ),
      targetPort: pulumi.decodeInput(map['targetPort'], pulumi.decodeInt),
    );
  }
}
