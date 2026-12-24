// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authentication_policy.dart';
import 'authorization_config.dart';
import 'awsv4_signature.dart';
import 'client_tls_settings.dart';

/// The authentication and authorization settings for a BackendService.
class const SecuritySettings({
  /// [Deprecated] Use clientTlsPolicy instead.
  final pulumi.Input<String?>? authentication,

  /// [Deprecated] Authentication policy defines what authentication methods can be accepted on backends, and if authenticated, which method/certificate will set the request principal. request principal.
  final pulumi.Input<AuthenticationPolicy?>? authenticationPolicy,

  /// [Deprecated] Authorization config defines the Role Based Access Control (RBAC) config. Authorization config defines the Role Based Access Control (RBAC) config.
  final pulumi.Input<AuthorizationConfig?>? authorizationConfig,

  /// The configuration needed to generate a signature for access to private storage buckets that support AWS's Signature Version 4 for authentication. Allowed only for INTERNET_IP_PORT and INTERNET_FQDN_PORT NEG backends.
  final pulumi.Input<AWSV4Signature?>? awsV4Authentication,

  /// Optional. A URL referring to a networksecurity.ClientTlsPolicy resource that describes how clients should authenticate with this service's backends. clientTlsPolicy only applies to a global BackendService with the loadBalancingScheme set to INTERNAL_SELF_MANAGED. If left blank, communications are not encrypted.
  final pulumi.Input<String?>? clientTlsPolicy,

  /// [Deprecated] TLS Settings for the backend service.
  final pulumi.Input<ClientTlsSettings?>? clientTlsSettings,

  /// Optional. A list of Subject Alternative Names (SANs) that the client verifies during a mutual TLS handshake with an server/endpoint for this BackendService. When the server presents its X.509 certificate to the client, the client inspects the certificate's subjectAltName field. If the field contains one of the specified values, the communication continues. Otherwise, it fails. This additional check enables the client to verify that the server is authorized to run the requested service. Note that the contents of the server certificate's subjectAltName field are configured by the Public Key Infrastructure which provisions server identities. Only applies to a global BackendService with loadBalancingScheme set to INTERNAL_SELF_MANAGED. Only applies when BackendService has an attached clientTlsPolicy with clientCertificate (mTLS mode).
  final pulumi.Input<List<String>?>? subjectAltNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': ?authentication,
      'authenticationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AuthenticationPolicy,
            Map<String, dynamic>
          >(authenticationPolicy, (value) => value.toMap()),
      'authorizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationConfig,
            Map<String, dynamic>
          >(authorizationConfig, (value) => value.toMap()),
      'awsV4Authentication':
          ?pulumi.Input.mapOptionalInputValue<
            AWSV4Signature,
            Map<String, dynamic>
          >(awsV4Authentication, (value) => value.toMap()),
      'clientTlsPolicy': ?clientTlsPolicy,
      'clientTlsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ClientTlsSettings,
            Map<String, dynamic>
          >(clientTlsSettings, (value) => value.toMap()),
      'subjectAltNames': ?subjectAltNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        pulumi.decodeString,
      ),
      authenticationPolicy: pulumi.decodeOptionalObjectInput(
        map['authenticationPolicy'],
        AuthenticationPolicy.fromMap,
      ),
      authorizationConfig: pulumi.decodeOptionalObjectInput(
        map['authorizationConfig'],
        AuthorizationConfig.fromMap,
      ),
      awsV4Authentication: pulumi.decodeOptionalObjectInput(
        map['awsV4Authentication'],
        AWSV4Signature.fromMap,
      ),
      clientTlsPolicy: pulumi.decodeOptionalInput(
        map['clientTlsPolicy'],
        pulumi.decodeString,
      ),
      clientTlsSettings: pulumi.decodeOptionalObjectInput(
        map['clientTlsSettings'],
        ClientTlsSettings.fromMap,
      ),
      subjectAltNames: pulumi.decodeOptionalInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
