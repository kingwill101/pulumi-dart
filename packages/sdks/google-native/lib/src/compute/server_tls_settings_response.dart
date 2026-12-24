// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_context_response.dart';

/// The TLS settings for the server.
class const ServerTlsSettingsResponse({
  /// Configures the mechanism to obtain security certificates and identity information.
  required final pulumi.Input<TlsContextResponse> proxyTlsContext,

  /// A list of alternate names to verify the subject identity in the certificate presented by the client.
  required final pulumi.Input<List<String>> subjectAltNames,

  /// Indicates whether connections should be secured using TLS. The value of this field determines how TLS is enforced. This field can be set to one of the following: - SIMPLE Secure connections with standard TLS semantics. - MUTUAL Secure connections to the backends using mutual TLS by presenting client certificates for authentication.
  required final pulumi.Input<String> tlsMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'proxyTlsContext':
          pulumi.Input.mapInputValue<TlsContextResponse, Map<String, dynamic>>(
            proxyTlsContext,
            (value) => value.toMap(),
          ),
      'subjectAltNames': subjectAltNames,
      'tlsMode': tlsMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      proxyTlsContext: pulumi.decodeObjectInput(
        map['proxyTlsContext'],
        TlsContextResponse.fromMap,
      ),
      subjectAltNames: pulumi.decodeInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tlsMode: pulumi.decodeInput(map['tlsMode'], pulumi.decodeString),
    );
  }
}
