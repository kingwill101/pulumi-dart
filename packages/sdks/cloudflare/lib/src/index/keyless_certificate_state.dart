// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keyless_certificate_tunnel.dart';

/// Input properties used for looking up and filtering KeylessCertificate resources.
class const KeylessCertificateState({
  /// A ubiquitous bundle has the highest probability of being verified everywhere, even by clients using outdated or unusual trust stores. An optimal bundle uses the shortest chain and newest intermediates. And the force bundle verifies the chain, but does not otherwise modify it.
  /// Available values: "ubiquitous", "optimal", "force".
  final pulumi.Input<String?>? bundleMethod,

  /// The zone's SSL certificate or SSL certificate and intermediate(s).
  final pulumi.Input<String?>? certificate,

  /// When the Keyless SSL was created.
  final pulumi.Input<String?>? createdOn,

  /// Whether or not the Keyless SSL is on or off.
  final pulumi.Input<bool?>? enabled,

  /// The keyless SSL name.
  final pulumi.Input<String?>? host,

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
  final pulumi.Input<KeylessCertificateTunnel?>? tunnel,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': ?bundleMethod,
      'certificate': ?certificate,
      'createdOn': ?createdOn,
      'enabled': ?enabled,
      'host': ?host,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'permissions': ?permissions,
      'port': ?port,
      'status': ?status,
      'tunnel':
          ?pulumi.Input.mapOptionalInputValue<
            KeylessCertificateTunnel,
            Map<String, dynamic>
          >(tunnel, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleMethod: pulumi.decodeOptionalInput(
        map['bundleMethod'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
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
        KeylessCertificateTunnel.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
