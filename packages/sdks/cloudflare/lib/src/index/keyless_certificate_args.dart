// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keyless_certificate_tunnel.dart';

/// {@template pulumi_index_keyless_certificate_keyless_certificate_args_doc}
/// The set of arguments for KeylessCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_keyless_certificate_keyless_certificate_args_doc}
class const KeylessCertificateArgs({
  /// A ubiquitous bundle has the highest probability of being verified everywhere, even by clients using outdated or unusual trust stores. An optimal bundle uses the shortest chain and newest intermediates. And the force bundle verifies the chain, but does not otherwise modify it.
  /// Available values: "ubiquitous", "optimal", "force".
  final pulumi.Input<String?>? bundleMethod,

  /// The zone's SSL certificate or SSL certificate and intermediate(s).
  required final pulumi.Input<String> certificate,

  /// Whether or not the Keyless SSL is on or off.
  final pulumi.Input<bool?>? enabled,

  /// The keyless SSL name.
  required final pulumi.Input<String> host,

  /// The keyless SSL name.
  final pulumi.Input<String?>? name,

  /// The keyless SSL port used to communicate between Cloudflare and the client's Keyless SSL server.
  final pulumi.Input<double?>? port,

  /// Configuration for using Keyless SSL through a Cloudflare Tunnel.
  final pulumi.Input<KeylessCertificateTunnel?>? tunnel,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': ?bundleMethod,
      'certificate': certificate,
      'enabled': ?enabled,
      'host': host,
      'name': ?name,
      'port': ?port,
      'tunnel':
          ?pulumi.Input.mapOptionalInputValue<
            KeylessCertificateTunnel,
            Map<String, dynamic>
          >(tunnel, (value) => value.toMap()),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleMethod: pulumi.decodeOptionalInput(
        map['bundleMethod'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      tunnel: pulumi.decodeOptionalObjectInput(
        map['tunnel'],
        KeylessCertificateTunnel.fromMap,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
