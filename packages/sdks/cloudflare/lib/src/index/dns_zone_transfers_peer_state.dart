// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DnsZoneTransfersPeer resources.
class const DnsZoneTransfersPeerState({
  final pulumi.Input<String?>? accountId,

  /// IPv4/IPv6 address of primary or secondary nameserver, depending on what zone this peer is linked to. For primary zones this IP defines the IP of the secondary nameserver Cloudflare will NOTIFY upon zone changes. For secondary zones this IP defines the IP of the primary nameserver Cloudflare will send AXFR/IXFR requests to.
  final pulumi.Input<String?>? ip,

  /// Enable IXFR transfer protocol, default is AXFR. Only applicable to secondary zones.
  final pulumi.Input<bool?>? ixfrEnable,

  /// The name of the peer.
  final pulumi.Input<String?>? name,

  /// DNS port of primary or secondary nameserver, depending on what zone this peer is linked to.
  final pulumi.Input<double?>? port,

  /// TSIG authentication will be used for zone transfer if configured.
  final pulumi.Input<String?>? tsigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'ip': ?ip,
      'ixfrEnable': ?ixfrEnable,
      'name': ?name,
      'port': ?port,
      'tsigId': ?tsigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      ixfrEnable: pulumi.decodeOptionalInput(
        map['ixfrEnable'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      tsigId: pulumi.decodeOptionalInput(map['tsigId'], pulumi.decodeString),
    );
  }
}
