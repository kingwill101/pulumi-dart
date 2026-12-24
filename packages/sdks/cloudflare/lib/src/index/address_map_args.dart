// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_map_membership.dart';

/// {@template pulumi_index_address_map_address_map_args_doc}
/// The set of arguments for AddressMap.
/// {@endtemplate}
/// {@macro pulumi_index_address_map_address_map_args_doc}
class const AddressMapArgs({
  /// Identifier of a Cloudflare account.
  required final pulumi.Input<String> accountId,

  /// If you have legacy TLS clients which do not send the TLS server name indicator, then you can specify one default SNI on the map. If Cloudflare receives a TLS handshake from a client without an SNI, it will respond with the default SNI on those IPs. The default SNI can be any valid zone or subdomain owned by the account.
  final pulumi.Input<String?>? defaultSni,

  /// An optional description field which may be used to describe the types of IPs or zones on the map.
  final pulumi.Input<String?>? description,

  /// Whether the Address Map is enabled or not. Cloudflare's DNS will not respond with IP addresses on an Address Map until the map is enabled.
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<List<String>?>? ips,

  /// Zones and Accounts which will be assigned IPs on this Address Map. A zone membership will take priority over an account membership.
  final pulumi.Input<List<AddressMapMembership>?>? memberships,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'defaultSni': ?defaultSni,
      'description': ?description,
      'enabled': ?enabled,
      'ips': ?ips,
      'memberships':
          ?pulumi.Input.mapOptionalInputValue<
            List<AddressMapMembership>,
            List<Map<String, dynamic>>
          >(
            memberships,
            (value) =>
                pulumi.Input.encodeList<
                  AddressMapMembership,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      defaultSni: pulumi.decodeOptionalInput(
        map['defaultSni'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      memberships: pulumi.decodeOptionalInput(
        map['memberships'],
        (value) => pulumi.decodeObjectList(value, AddressMapMembership.fromMap),
      ),
    );
  }
}
