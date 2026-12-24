// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServerAddressByClientCIDR helps the client to determine the server address that they should use, depending on the clientCIDR that they match.
class const ServerAddressByClientCIDRPatch({
  /// The CIDR with which clients can match their IP to figure out the server address that they should use.
  final pulumi.Input<String?>? clientCIDR,

  /// Address of this server, suitable for a client that matches the above CIDR. This can be a hostname, hostname:port, IP or IP:port.
  final pulumi.Input<String?>? serverAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCIDR': ?clientCIDR,
      'serverAddress': ?serverAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCIDR: pulumi.decodeOptionalInput(
        map['clientCIDR'],
        pulumi.decodeString,
      ),
      serverAddress: pulumi.decodeOptionalInput(
        map['serverAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
