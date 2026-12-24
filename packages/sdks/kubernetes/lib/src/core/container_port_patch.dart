// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ContainerPort represents a network port in a single container.
class const ContainerPortPatch({
  /// Number of port to expose on the pod's IP address. This must be a valid port number, 0 &lt; x &lt; 65536.
  final pulumi.Input<int?>? containerPort,

  /// What host IP to bind the external port to.
  final pulumi.Input<String?>? hostIP,

  /// Number of port to expose on the host. If specified, this must be a valid port number, 0 &lt; x &lt; 65536. If HostNetwork is specified, this must match ContainerPort. Most containers do not need this.
  final pulumi.Input<int?>? hostPort,

  /// If specified, this must be an IANA_SVC_NAME and unique within the pod. Each named port in a pod must have a unique name. Name for the port that can be referred to by services.
  final pulumi.Input<String?>? name,

  /// Protocol for port. Must be UDP, TCP, or SCTP. Defaults to "TCP".
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPort': ?containerPort,
      'hostIP': ?hostIP,
      'hostPort': ?hostPort,
      'name': ?name,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeInt,
      ),
      hostIP: pulumi.decodeOptionalInput(map['hostIP'], pulumi.decodeString),
      hostPort: pulumi.decodeOptionalInput(map['hostPort'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
