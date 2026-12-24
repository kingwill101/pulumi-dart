// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Endpoint
class const RdsDbClusterEndpointResponse({
  /// The connection endpoint for the DB cluster.
  final pulumi.Input<String?>? address,

  /// The port number that will accept connections on this DB cluster.
  final pulumi.Input<String?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
    );
  }
}
