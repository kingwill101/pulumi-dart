// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAddressMapsResult({
  /// If set to false, then the Address Map cannot be deleted via API. This is true for Cloudflare-managed maps.
  required final pulumi.Input<bool> canDelete,

  /// If set to false, then the IPs on the Address Map cannot be modified via the API. This is true for Cloudflare-managed maps.
  required final pulumi.Input<bool> canModifyIps,
  required final pulumi.Input<String> createdAt,

  /// If you have legacy TLS clients which do not send the TLS server name indicator, then you can specify one default SNI on the map. If Cloudflare receives a TLS handshake from a client without an SNI, it will respond with the default SNI on those IPs. The default SNI can be any valid zone or subdomain owned by the account.
  required final pulumi.Input<String> defaultSni,

  /// An optional description field which may be used to describe the types of IPs or zones on the map.
  required final pulumi.Input<String> description,

  /// Whether the Address Map is enabled or not. Cloudflare's DNS will not respond with IP addresses on an Address Map until the map is enabled.
  required final pulumi.Input<bool> enabled,

  /// Identifier of an Address Map.
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> modifiedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canDelete': canDelete,
      'canModifyIps': canModifyIps,
      'createdAt': createdAt,
      'defaultSni': defaultSni,
      'description': description,
      'enabled': enabled,
      'id': id,
      'modifiedAt': modifiedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canDelete: pulumi.decodeInput(map['canDelete'], pulumi.decodeBool),
      canModifyIps: pulumi.decodeInput(map['canModifyIps'], pulumi.decodeBool),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      defaultSni: pulumi.decodeInput(map['defaultSni'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
    );
  }
}
