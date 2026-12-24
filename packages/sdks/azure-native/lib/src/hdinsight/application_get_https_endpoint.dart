// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the application HTTP endpoints.
class const ApplicationGetHttpsEndpoint({
  /// The list of access modes for the application.
  final pulumi.Input<List<String>?>? accessModes,

  /// The destination port to connect to.
  final pulumi.Input<int?>? destinationPort,

  /// The value indicates whether to disable GatewayAuth.
  final pulumi.Input<bool?>? disableGatewayAuth,

  /// The private ip address of the endpoint.
  final pulumi.Input<String?>? privateIPAddress,

  /// The subdomain suffix of the application.
  final pulumi.Input<String?>? subDomainSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessModes': ?accessModes,
      'destinationPort': ?destinationPort,
      'disableGatewayAuth': ?disableGatewayAuth,
      'privateIPAddress': ?privateIPAddress,
      'subDomainSuffix': ?subDomainSuffix,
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
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      subDomainSuffix: pulumi.decodeOptionalInput(
        map['subDomainSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
