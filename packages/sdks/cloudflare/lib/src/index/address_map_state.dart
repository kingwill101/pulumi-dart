// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_map_membership.dart';

/// Input properties used for looking up and filtering AddressMap resources.
class const AddressMapState({
  /// Identifier of a Cloudflare account.
  final pulumi.Input<String?>? accountId,

  /// If set to false, then the Address Map cannot be deleted via API. This is true for Cloudflare-managed maps.
  final pulumi.Input<bool?>? canDelete,

  /// If set to false, then the IPs on the Address Map cannot be modified via the API. This is true for Cloudflare-managed maps.
  final pulumi.Input<bool?>? canModifyIps,
  final pulumi.Input<String?>? createdAt,

  /// If you have legacy TLS clients which do not send the TLS server name indicator, then you can specify one default SNI on the map. If Cloudflare receives a TLS handshake from a client without an SNI, it will respond with the default SNI on those IPs. The default SNI can be any valid zone or subdomain owned by the account.
  final pulumi.Input<String?>? defaultSni,

  /// An optional description field which may be used to describe the types of IPs or zones on the map.
  final pulumi.Input<String?>? description,

  /// Whether the Address Map is enabled or not. Cloudflare's DNS will not respond with IP addresses on an Address Map until the map is enabled.
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<List<String>?>? ips,

  /// Zones and Accounts which will be assigned IPs on this Address Map. A zone membership will take priority over an account membership.
  final pulumi.Input<List<AddressMapMembership>?>? memberships,
  final pulumi.Input<String?>? modifiedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'canDelete': ?canDelete,
      'canModifyIps': ?canModifyIps,
      'createdAt': ?createdAt,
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
      'modifiedAt': ?modifiedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      canDelete: pulumi.decodeOptionalInput(
        map['canDelete'],
        pulumi.decodeBool,
      ),
      canModifyIps: pulumi.decodeOptionalInput(
        map['canModifyIps'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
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
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
