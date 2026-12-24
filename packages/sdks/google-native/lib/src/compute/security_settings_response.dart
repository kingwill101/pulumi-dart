// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authentication_policy_response.dart';
import 'authorization_config_response.dart';
import 'awsv4_signature_response.dart';
import 'client_tls_settings_response.dart';

/// The authentication and authorization settings for a BackendService.
class const SecuritySettingsResponse({
  /// [Deprecated] Use clientTlsPolicy instead.
  required final pulumi.Input<String> authentication,

  /// [Deprecated] Authentication policy defines what authentication methods can be accepted on backends, and if authenticated, which method/certificate will set the request principal. request principal.
  required final pulumi.Input<AuthenticationPolicyResponse>
  authenticationPolicy,

  /// [Deprecated] Authorization config defines the Role Based Access Control (RBAC) config. Authorization config defines the Role Based Access Control (RBAC) config.
  required final pulumi.Input<AuthorizationConfigResponse> authorizationConfig,

  /// The configuration needed to generate a signature for access to private storage buckets that support AWS's Signature Version 4 for authentication. Allowed only for INTERNET_IP_PORT and INTERNET_FQDN_PORT NEG backends.
  required final pulumi.Input<AWSV4SignatureResponse> awsV4Authentication,

  /// Optional. A URL referring to a networksecurity.ClientTlsPolicy resource that describes how clients should authenticate with this service's backends. clientTlsPolicy only applies to a global BackendService with the loadBalancingScheme set to INTERNAL_SELF_MANAGED. If left blank, communications are not encrypted.
  required final pulumi.Input<String> clientTlsPolicy,

  /// [Deprecated] TLS Settings for the backend service.
  required final pulumi.Input<ClientTlsSettingsResponse> clientTlsSettings,

  /// Optional. A list of Subject Alternative Names (SANs) that the client verifies during a mutual TLS handshake with an server/endpoint for this BackendService. When the server presents its X.509 certificate to the client, the client inspects the certificate's subjectAltName field. If the field contains one of the specified values, the communication continues. Otherwise, it fails. This additional check enables the client to verify that the server is authorized to run the requested service. Note that the contents of the server certificate's subjectAltName field are configured by the Public Key Infrastructure which provisions server identities. Only applies to a global BackendService with loadBalancingScheme set to INTERNAL_SELF_MANAGED. Only applies when BackendService has an attached clientTlsPolicy with clientCertificate (mTLS mode).
  required final pulumi.Input<List<String>> subjectAltNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'authenticationPolicy':
          pulumi.Input.mapInputValue<
            AuthenticationPolicyResponse,
            Map<String, dynamic>
          >(authenticationPolicy, (value) => value.toMap()),
      'authorizationConfig':
          pulumi.Input.mapInputValue<
            AuthorizationConfigResponse,
            Map<String, dynamic>
          >(authorizationConfig, (value) => value.toMap()),
      'awsV4Authentication':
          pulumi.Input.mapInputValue<
            AWSV4SignatureResponse,
            Map<String, dynamic>
          >(awsV4Authentication, (value) => value.toMap()),
      'clientTlsPolicy': clientTlsPolicy,
      'clientTlsSettings':
          pulumi.Input.mapInputValue<
            ClientTlsSettingsResponse,
            Map<String, dynamic>
          >(clientTlsSettings, (value) => value.toMap()),
      'subjectAltNames': subjectAltNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeInput(
        map['authentication'],
        pulumi.decodeString,
      ),
      authenticationPolicy: pulumi.decodeObjectInput(
        map['authenticationPolicy'],
        AuthenticationPolicyResponse.fromMap,
      ),
      authorizationConfig: pulumi.decodeObjectInput(
        map['authorizationConfig'],
        AuthorizationConfigResponse.fromMap,
      ),
      awsV4Authentication: pulumi.decodeObjectInput(
        map['awsV4Authentication'],
        AWSV4SignatureResponse.fromMap,
      ),
      clientTlsPolicy: pulumi.decodeInput(
        map['clientTlsPolicy'],
        pulumi.decodeString,
      ),
      clientTlsSettings: pulumi.decodeObjectInput(
        map['clientTlsSettings'],
        ClientTlsSettingsResponse.fromMap,
      ),
      subjectAltNames: pulumi.decodeInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
