// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the application HTTP endpoints.
class const ApplicationGetHttpsEndpointResponse({
  /// The list of access modes for the application.
  final pulumi.Input<List<String>?>? accessModes,

  /// The destination port to connect to.
  final pulumi.Input<int?>? destinationPort,

  /// The value indicates whether to disable GatewayAuth.
  final pulumi.Input<bool?>? disableGatewayAuth,

  /// The location of the endpoint.
  required final pulumi.Input<String> location,

  /// The private ip address of the endpoint.
  final pulumi.Input<String?>? privateIPAddress,

  /// The public port to connect to.
  required final pulumi.Input<int> publicPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessModes': ?accessModes,
      'destinationPort': ?destinationPort,
      'disableGatewayAuth': ?disableGatewayAuth,
      'location': location,
      'privateIPAddress': ?privateIPAddress,
      'publicPort': publicPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessModes: pulumi.decodeOptionalInput(
        map['accessModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      disableGatewayAuth: pulumi.decodeOptionalInput(
        map['disableGatewayAuth'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      publicPort: pulumi.decodeInput(map['publicPort'], pulumi.decodeInt),
    );
  }
}
