// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_tls_info_common_name_response.dart';

/// TLS configuration information for virtual hosts and TargetServers.
class const GoogleCloudApigeeV1TlsInfoResponse({
  /// The SSL/TLS cipher suites to be used. For programmable proxies, it must be one of the cipher suite names listed in: http://docs.oracle.com/javase/8/docs/technotes/guides/security/StandardNames.html#ciphersuites. For configurable proxies, it must follow the configuration specified in: https://commondatastorage.googleapis.com/chromium-boringssl-docs/ssl.h.html#Cipher-suite-configuration. This setting has no effect for configurable proxies when negotiating TLS 1.3.
  required final pulumi.Input<List<String>> ciphers,

  /// Optional. Enables two-way TLS.
  required final pulumi.Input<bool> clientAuthEnabled,

  /// The TLS Common Name of the certificate.
  required final pulumi.Input<GoogleCloudApigeeV1TlsInfoCommonNameResponse>
  commonName,

  /// Enables TLS. If false, neither one-way nor two-way TLS will be enabled.
  required final pulumi.Input<bool> enabled,

  /// If true, Edge ignores TLS certificate errors. Valid when configuring TLS for target servers and target endpoints, and when configuring virtual hosts that use 2-way TLS. When used with a target endpoint/target server, if the backend system uses SNI and returns a cert with a subject Distinguished Name (DN) that does not match the hostname, there is no way to ignore the error and the connection fails.
  required final pulumi.Input<bool> ignoreValidationErrors,

  /// Required if `client_auth_enabled` is true. The resource ID for the alias containing the private key and cert.
  required final pulumi.Input<String> keyAlias,

  /// Required if `client_auth_enabled` is true. The resource ID of the keystore.
  required final pulumi.Input<String> keyStore,

  /// The TLS versioins to be used.
  required final pulumi.Input<List<String>> protocols,

  /// The resource ID of the truststore.
  required final pulumi.Input<String> trustStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciphers': ciphers,
      'clientAuthEnabled': clientAuthEnabled,
      'commonName':
          pulumi.Input.mapInputValue<
            GoogleCloudApigeeV1TlsInfoCommonNameResponse,
            Map<String, dynamic>
          >(commonName, (value) => value.toMap()),
      'enabled': enabled,
      'ignoreValidationErrors': ignoreValidationErrors,
      'keyAlias': keyAlias,
      'keyStore': keyStore,
      'protocols': protocols,
      'trustStore': trustStore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciphers: pulumi.decodeInput(
        map['ciphers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientAuthEnabled: pulumi.decodeInput(
        map['clientAuthEnabled'],
        pulumi.decodeBool,
      ),
      commonName: pulumi.decodeObjectInput(
        map['commonName'],
        GoogleCloudApigeeV1TlsInfoCommonNameResponse.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      ignoreValidationErrors: pulumi.decodeInput(
        map['ignoreValidationErrors'],
        pulumi.decodeBool,
      ),
      keyAlias: pulumi.decodeInput(map['keyAlias'], pulumi.decodeString),
      keyStore: pulumi.decodeInput(map['keyStore'], pulumi.decodeString),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustStore: pulumi.decodeInput(map['trustStore'], pulumi.decodeString),
    );
  }
}
