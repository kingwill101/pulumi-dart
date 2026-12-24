// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HadoopClusterRolesEdgeNodeHttpsEndpoint({
  /// A list of access modes for the application.
  final pulumi.Input<List<String>?>? accessModes,

  /// The destination port to connect to.
  final pulumi.Input<int?>? destinationPort,

  /// The value indicates whether the gateway authentication is enabled or not.
  final pulumi.Input<bool?>? disableGatewayAuth,

  /// The private ip address of the endpoint.
  final pulumi.Input<String?>? privateIpAddress,

  /// The application's subdomain suffix.
  final pulumi.Input<String?>? subDomainSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessModes': ?accessModes,
      'destinationPort': ?destinationPort,
      'disableGatewayAuth': ?disableGatewayAuth,
      'privateIpAddress': ?privateIpAddress,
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
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      subDomainSuffix: pulumi.decodeOptionalInput(
        map['subDomainSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
