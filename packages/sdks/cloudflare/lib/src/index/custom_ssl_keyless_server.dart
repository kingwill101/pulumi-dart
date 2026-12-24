// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_ssl_keyless_server_tunnel.dart';

class const CustomSslKeylessServer({
  /// When the Keyless SSL was created.
  final pulumi.Input<String?>? createdOn,

  /// Whether or not the Keyless SSL is on or off.
  final pulumi.Input<bool?>? enabled,

  /// The keyless SSL name.
  final pulumi.Input<String?>? host,

  /// Keyless certificate identifier tag.
  final pulumi.Input<String?>? id,

  /// When the Keyless SSL was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The keyless SSL name.
  final pulumi.Input<String?>? name,

  /// Available permissions for the Keyless SSL for the current user requesting the item.
  final pulumi.Input<List<String>?>? permissions,

  /// The keyless SSL port used to communicate between Cloudflare and the client's Keyless SSL server.
  final pulumi.Input<double?>? port,

  /// Status of the Keyless SSL.
  /// Available values: "active", "deleted".
  final pulumi.Input<String?>? status,

  /// Configuration for using Keyless SSL through a Cloudflare Tunnel.
  final pulumi.Input<CustomSslKeylessServerTunnel?>? tunnel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'enabled': ?enabled,
      'host': ?host,
      'id': ?id,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'permissions': ?permissions,
      'port': ?port,
      'status': ?status,
      'tunnel':
          ?pulumi.Input.mapOptionalInputValue<
            CustomSslKeylessServerTunnel,
            Map<String, dynamic>
          >(tunnel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tunnel: pulumi.decodeOptionalObjectInput(
        map['tunnel'],
        CustomSslKeylessServerTunnel.fromMap,
      ),
    );
  }
}
