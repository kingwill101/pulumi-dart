// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_tls_settings_mode.dart';
import 'tls_context.dart';

/// [Deprecated] The client side authentication settings for connection originating from the backend service. the backend service.
class const ClientTlsSettings({
  /// Configures the mechanism to obtain client-side security certificates and identity information. This field is only applicable when mode is set to MUTUAL.
  final pulumi.Input<TlsContext?>? clientTlsContext,

  /// Indicates whether connections to this port should be secured using TLS. The value of this field determines how TLS is enforced. This can be set to one of the following values: DISABLE: Do not setup a TLS connection to the backends. SIMPLE: Originate a TLS connection to the backends. MUTUAL: Secure connections to the backends using mutual TLS by presenting client certificates for authentication.
  final pulumi.Input<ClientTlsSettingsMode?>? mode,

  /// SNI string to present to the server during TLS handshake. This field is applicable only when mode is SIMPLE or MUTUAL.
  final pulumi.Input<String?>? sni,

  /// A list of alternate names to verify the subject identity in the certificate.If specified, the proxy will verify that the server certificate's subject alt name matches one of the specified values. This field is applicable only when mode is SIMPLE or MUTUAL.
  final pulumi.Input<List<String>?>? subjectAltNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientTlsContext':
          ?pulumi.Input.mapOptionalInputValue<TlsContext, Map<String, dynamic>>(
            clientTlsContext,
            (value) => value.toMap(),
          ),
      'mode':
          ?pulumi.Input.mapOptionalInputValue<ClientTlsSettingsMode, String>(
            mode,
            (value) => value.wireValue,
          ),
      'sni': ?sni,
      'subjectAltNames': ?subjectAltNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientTlsContext: pulumi.decodeOptionalObjectInput(
        map['clientTlsContext'],
        TlsContext.fromMap,
      ),
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        ClientTlsSettingsMode.fromValue,
      ),
      sni: pulumi.decodeOptionalInput(map['sni'], pulumi.decodeString),
      subjectAltNames: pulumi.decodeOptionalInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
