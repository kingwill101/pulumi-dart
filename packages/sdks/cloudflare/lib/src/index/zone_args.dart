// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_account.dart';

/// {@template pulumi_index_zone_zone_args_doc}
/// The set of arguments for Zone.
/// {@endtemplate}
/// {@macro pulumi_index_zone_zone_args_doc}
class const ZoneArgs({
  required final pulumi.Input<ZoneAccount> account,

  /// The domain name. Per [RFC 1035](https://datatracker.ietf.org/doc/html/rfc1035#section-2.3.4) the overall zone name can be up to 253 characters, with each segment ("label") not exceeding 63 characters.
  required final pulumi.Input<String> name,

  /// Indicates whether the zone is only using Cloudflare DNS services. A
  /// true value means the zone will not receive security or performance
  /// benefits.
  final pulumi.Input<bool?>? paused,

  /// A full zone implies that DNS is hosted with Cloudflare. A partial zone is
  /// typically a partner-hosted zone or a CNAME setup.
  /// Available values: "full", "partial", "secondary", "internal".
  final pulumi.Input<String?>? type,

  /// An array of domains used for custom name servers. This is only
  /// available for Business and Enterprise plans.
  final pulumi.Input<List<String>?>? vanityNameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': pulumi.Input.mapInputValue<ZoneAccount, Map<String, dynamic>>(
        account,
        (value) => value.toMap(),
      ),
      'name': name,
      'paused': ?paused,
      'type': ?type,
      'vanityNameServers': ?vanityNameServers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeObjectInput(map['account'], ZoneAccount.fromMap),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vanityNameServers: pulumi.decodeOptionalInput(
        map['vanityNameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
