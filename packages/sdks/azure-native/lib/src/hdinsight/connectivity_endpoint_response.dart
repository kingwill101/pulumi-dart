// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The connectivity properties
class const ConnectivityEndpointResponse({
  /// The location of the endpoint.
  final pulumi.Input<String?>? location,

  /// The name of the endpoint.
  final pulumi.Input<String?>? name,

  /// The port to connect to.
  final pulumi.Input<int?>? port,

  /// The private ip address of the endpoint.
  final pulumi.Input<String?>? privateIPAddress,

  /// The protocol of the endpoint.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'port': ?port,
      'privateIPAddress': ?privateIPAddress,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
