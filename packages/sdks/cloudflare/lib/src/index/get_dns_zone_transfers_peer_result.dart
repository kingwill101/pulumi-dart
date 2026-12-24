// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDnsZoneTransfersPeer.
class const GetDnsZoneTransfersPeerResult({
  final String? accountId,

  /// The ID of this resource.
  final String? id,

  /// IPv4/IPv6 address of primary or secondary nameserver, depending on what zone this peer is linked to. For primary zones this IP defines the IP of the secondary nameserver Cloudflare will NOTIFY upon zone changes. For secondary zones this IP defines the IP of the primary nameserver Cloudflare will send AXFR/IXFR requests to.
  final String? ip,

  /// Enable IXFR transfer protocol, default is AXFR. Only applicable to secondary zones.
  final bool? ixfrEnable,

  /// The name of the peer.
  final String? name,
  final String? peerId,

  /// DNS port of primary or secondary nameserver, depending on what zone this peer is linked to.
  final double? port,

  /// TSIG authentication will be used for zone transfer if configured.
  final String? tsigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'ip': ?ip,
      'ixfrEnable': ?ixfrEnable,
      'name': ?name,
      'peerId': ?peerId,
      'port': ?port,
      'tsigId': ?tsigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ip: pulumi.decodeOptional(map['ip'], pulumi.decodeString),
      ixfrEnable: pulumi.decodeOptional(map['ixfrEnable'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerId: pulumi.decodeOptional(map['peerId'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeNumber),
      tsigId: pulumi.decodeOptional(map['tsigId'], pulumi.decodeString),
    );
  }
}
