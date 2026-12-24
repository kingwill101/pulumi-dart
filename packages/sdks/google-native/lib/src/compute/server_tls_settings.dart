// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_tls_settings_tls_mode.dart';
import 'tls_context.dart';

/// The TLS settings for the server.
class const ServerTlsSettings({
  /// Configures the mechanism to obtain security certificates and identity information.
  final pulumi.Input<TlsContext?>? proxyTlsContext,

  /// A list of alternate names to verify the subject identity in the certificate presented by the client.
  final pulumi.Input<List<String>?>? subjectAltNames,

  /// Indicates whether connections should be secured using TLS. The value of this field determines how TLS is enforced. This field can be set to one of the following: - SIMPLE Secure connections with standard TLS semantics. - MUTUAL Secure connections to the backends using mutual TLS by presenting client certificates for authentication.
  final pulumi.Input<ServerTlsSettingsTlsMode?>? tlsMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'proxyTlsContext':
          ?pulumi.Input.mapOptionalInputValue<TlsContext, Map<String, dynamic>>(
            proxyTlsContext,
            (value) => value.toMap(),
          ),
      'subjectAltNames': ?subjectAltNames,
      'tlsMode':
          ?pulumi.Input.mapOptionalInputValue<ServerTlsSettingsTlsMode, String>(
            tlsMode,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      proxyTlsContext: pulumi.decodeOptionalObjectInput(
        map['proxyTlsContext'],
        TlsContext.fromMap,
      ),
      subjectAltNames: pulumi.decodeOptionalInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tlsMode: pulumi.decodeEnumOptionalInput(
        map['tlsMode'],
        ServerTlsSettingsTlsMode.fromValue,
      ),
    );
  }
}
