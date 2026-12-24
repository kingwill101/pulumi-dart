// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_keyless_certificate_tunnel.dart';

/// Result data returned by getKeylessCertificate.
class const GetKeylessCertificateResult({
  /// When the Keyless SSL was created.
  final String? createdOn,

  /// Whether or not the Keyless SSL is on or off.
  final bool? enabled,

  /// The keyless SSL name.
  final String? host,

  /// Keyless certificate identifier tag.
  final String? id,

  /// Keyless certificate identifier tag.
  final String? keylessCertificateId,

  /// When the Keyless SSL was last modified.
  final String? modifiedOn,

  /// The keyless SSL name.
  final String? name,

  /// Available permissions for the Keyless SSL for the current user requesting the item.
  final List<String>? permissions,

  /// The keyless SSL port used to communicate between Cloudflare and the client's Keyless SSL server.
  final double? port,

  /// Status of the Keyless SSL.
  /// Available values: "active", "deleted".
  final String? status,

  /// Configuration for using Keyless SSL through a Cloudflare Tunnel.
  final GetKeylessCertificateTunnel? tunnel,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'enabled': ?enabled,
      'host': ?host,
      'id': ?id,
      'keylessCertificateId': ?keylessCertificateId,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'permissions': ?permissions,
      'port': ?port,
      'status': ?status,
      'tunnel': ?tunnel?.toMap(),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keylessCertificateId: pulumi.decodeOptional(
        map['keylessCertificateId'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeNumber),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tunnel: pulumi.decodeNullableObject(
        map['tunnel'],
        GetKeylessCertificateTunnel.fromMap,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
