// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountDnsSettingsZoneDefaultsSoa({
  /// Time in seconds of being unable to query the primary server after which secondary servers should stop serving the zone.
  final pulumi.Input<double?>? expire,

  /// The time to live (TTL) for negative caching of records within the zone.
  final pulumi.Input<double?>? minTtl,

  /// The primary nameserver, which may be used for outbound zone transfers. If null, a Cloudflare-assigned value will be used.
  final pulumi.Input<String?>? mname,

  /// Time in seconds after which secondary servers should re-check the SOA record to see if the zone has been updated.
  final pulumi.Input<double?>? refresh,

  /// Time in seconds after which secondary servers should retry queries after the primary server was unresponsive.
  final pulumi.Input<double?>? retry,

  /// The email address of the zone administrator, with the first label representing the local part of the email address.
  final pulumi.Input<String?>? rname,

  /// The time to live (TTL) of the SOA record itself.
  final pulumi.Input<double?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expire': ?expire,
      'minTtl': ?minTtl,
      'mname': ?mname,
      'refresh': ?refresh,
      'retry': ?retry,
      'rname': ?rname,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expire: pulumi.decodeOptionalInput(map['expire'], pulumi.decodeNumber),
      minTtl: pulumi.decodeOptionalInput(map['minTtl'], pulumi.decodeNumber),
      mname: pulumi.decodeOptionalInput(map['mname'], pulumi.decodeString),
      refresh: pulumi.decodeOptionalInput(map['refresh'], pulumi.decodeNumber),
      retry: pulumi.decodeOptionalInput(map['retry'], pulumi.decodeNumber),
      rname: pulumi.decodeOptionalInput(map['rname'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeNumber),
    );
  }
}
