// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The kubernetes network settings information.
class const K8sNetworkSettingsResponse({
  /// If 1, then SQL Server forces all connections to be encrypted. By default, this option is 0
  final pulumi.Input<int?>? forceencryption,

  /// Specifies which ciphers are allowed by SQL Server for TLS
  final pulumi.Input<String?>? tlsciphers,

  /// A comma-separated list of which TLS protocols are allowed by SQL Server
  final pulumi.Input<String?>? tlsprotocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceencryption': ?forceencryption,
      'tlsciphers': ?tlsciphers,
      'tlsprotocols': ?tlsprotocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceencryption: pulumi.decodeOptionalInput(
        map['forceencryption'],
        pulumi.decodeInt,
      ),
      tlsciphers: pulumi.decodeOptionalInput(
        map['tlsciphers'],
        pulumi.decodeString,
      ),
      tlsprotocols: pulumi.decodeOptionalInput(
        map['tlsprotocols'],
        pulumi.decodeString,
      ),
    );
  }
}
