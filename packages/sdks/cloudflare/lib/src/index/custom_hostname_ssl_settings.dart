// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomHostnameSslSettings({
  /// An allowlist of ciphers for TLS termination. These ciphers must be in the BoringSSL format.
  final pulumi.Input<List<String>?>? ciphers,

  /// Whether or not Early Hints is enabled.
  /// Available values: "on", "off".
  final pulumi.Input<String?>? earlyHints,

  /// Whether or not HTTP2 is enabled.
  /// Available values: "on", "off".
  final pulumi.Input<String?>? http2,

  /// The minimum TLS version supported.
  /// Available values: "1.0", "1.1", "1.2", "1.3".
  final pulumi.Input<String?>? minTlsVersion,

  /// Whether or not TLS 1.3 is enabled.
  /// Available values: "on", "off".
  final pulumi.Input<String?>? tls13,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciphers': ?ciphers,
      'earlyHints': ?earlyHints,
      'http2': ?http2,
      'minTlsVersion': ?minTlsVersion,
      'tls13': ?tls13,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciphers: pulumi.decodeOptionalInput(
        map['ciphers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      earlyHints: pulumi.decodeOptionalInput(
        map['earlyHints'],
        pulumi.decodeString,
      ),
      http2: pulumi.decodeOptionalInput(map['http2'], pulumi.decodeString),
      minTlsVersion: pulumi.decodeOptionalInput(
        map['minTlsVersion'],
        pulumi.decodeString,
      ),
      tls13: pulumi.decodeOptionalInput(map['tls13'], pulumi.decodeString),
    );
  }
}
