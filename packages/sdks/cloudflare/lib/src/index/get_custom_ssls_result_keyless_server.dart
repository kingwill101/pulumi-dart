// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_ssls_result_keyless_server_tunnel.dart';

class const GetCustomSslsResultKeylessServer({
  /// When the Keyless SSL was created.
  required final pulumi.Input<String> createdOn,

  /// Whether or not the Keyless SSL is on or off.
  required final pulumi.Input<bool> enabled,

  /// The keyless SSL name.
  required final pulumi.Input<String> host,

  /// Keyless certificate identifier tag.
  required final pulumi.Input<String> id,

  /// When the Keyless SSL was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// The keyless SSL name.
  required final pulumi.Input<String> name,

  /// Available permissions for the Keyless SSL for the current user requesting the item.
  required final pulumi.Input<List<String>> permissions,

  /// The keyless SSL port used to communicate between Cloudflare and the client's Keyless SSL server.
  required final pulumi.Input<double> port,

  /// Status of the Keyless SSL.
  /// Available values: "active", "deleted".
  required final pulumi.Input<String> status,

  /// Configuration for using Keyless SSL through a Cloudflare Tunnel.
  required final pulumi.Input<GetCustomSslsResultKeylessServerTunnel> tunnel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'enabled': enabled,
      'host': host,
      'id': id,
      'modifiedOn': modifiedOn,
      'name': name,
      'permissions': permissions,
      'port': port,
      'status': status,
      'tunnel':
          pulumi.Input.mapInputValue<
            GetCustomSslsResultKeylessServerTunnel,
            Map<String, dynamic>
          >(tunnel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeNumber),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tunnel: pulumi.decodeObjectInput(
        map['tunnel'],
        GetCustomSslsResultKeylessServerTunnel.fromMap,
      ),
    );
  }
}
