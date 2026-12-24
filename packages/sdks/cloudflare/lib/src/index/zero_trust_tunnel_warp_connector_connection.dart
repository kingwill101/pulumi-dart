// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustTunnelWarpConnectorConnection({
  /// UUID of the Cloudflare Tunnel connector.
  final pulumi.Input<String?>? clientId,

  /// The cloudflared version used to establish this connection.
  final pulumi.Input<String?>? clientVersion,

  /// The Cloudflare data center used for this connection.
  final pulumi.Input<String?>? coloName,

  /// UUID of the Cloudflare Tunnel connection.
  final pulumi.Input<String?>? id,

  /// Cloudflare continues to track connections for several minutes after they disconnect. This is an optimization to improve latency and reliability of reconnecting.  If `true`, the connection has disconnected but is still being tracked. If `false`, the connection is actively serving traffic.
  final pulumi.Input<bool?>? isPendingReconnect,

  /// Timestamp of when the connection was established.
  final pulumi.Input<String?>? openedAt,

  /// The public IP address of the host running cloudflared.
  final pulumi.Input<String?>? originIp,

  /// UUID of the Cloudflare Tunnel connection.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientVersion': ?clientVersion,
      'coloName': ?coloName,
      'id': ?id,
      'isPendingReconnect': ?isPendingReconnect,
      'openedAt': ?openedAt,
      'originIp': ?originIp,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientVersion: pulumi.decodeOptionalInput(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      coloName: pulumi.decodeOptionalInput(
        map['coloName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isPendingReconnect: pulumi.decodeOptionalInput(
        map['isPendingReconnect'],
        pulumi.decodeBool,
      ),
      openedAt: pulumi.decodeOptionalInput(
        map['openedAt'],
        pulumi.decodeString,
      ),
      originIp: pulumi.decodeOptionalInput(
        map['originIp'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
