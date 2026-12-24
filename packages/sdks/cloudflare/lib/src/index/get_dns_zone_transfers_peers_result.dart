// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDnsZoneTransfersPeersResult({
  required final pulumi.Input<String> id,

  /// IPv4/IPv6 address of primary or secondary nameserver, depending on what zone this peer is linked to. For primary zones this IP defines the IP of the secondary nameserver Cloudflare will NOTIFY upon zone changes. For secondary zones this IP defines the IP of the primary nameserver Cloudflare will send AXFR/IXFR requests to.
  required final pulumi.Input<String> ip,

  /// Enable IXFR transfer protocol, default is AXFR. Only applicable to secondary zones.
  required final pulumi.Input<bool> ixfrEnable,

  /// The name of the peer.
  required final pulumi.Input<String> name,

  /// DNS port of primary or secondary nameserver, depending on what zone this peer is linked to.
  required final pulumi.Input<double> port,

  /// TSIG authentication will be used for zone transfer if configured.
  required final pulumi.Input<String> tsigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'ip': ip,
      'ixfrEnable': ixfrEnable,
      'name': name,
      'port': port,
      'tsigId': tsigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      ixfrEnable: pulumi.decodeInput(map['ixfrEnable'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeNumber),
      tsigId: pulumi.decodeInput(map['tsigId'], pulumi.decodeString),
    );
  }
}
