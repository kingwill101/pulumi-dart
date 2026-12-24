// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_certificate_config_response.dart';

/// The authentication information for accessing the master endpoint. Authentication can be done using HTTP basic auth or using client certificates.
class const MasterAuthResponse({
  /// [Output only] Base64-encoded public certificate used by clients to authenticate to the cluster endpoint.
  required final pulumi.Input<String> clientCertificate,

  /// Configuration for client certificate authentication on the cluster. For clusters before v1.12, if no configuration is specified, a client certificate is issued.
  required final pulumi.Input<ClientCertificateConfigResponse>
  clientCertificateConfig,

  /// [Output only] Base64-encoded private key used by clients to authenticate to the cluster endpoint.
  required final pulumi.Input<String> clientKey,

  /// [Output only] Base64-encoded public certificate that is the root of trust for the cluster.
  required final pulumi.Input<String> clusterCaCertificate,

  /// The password to use for HTTP basic authentication to the master endpoint. Because the master endpoint is open to the Internet, you should create a strong password. If a password is provided for cluster creation, username must be non-empty. Warning: basic authentication is deprecated, and will be removed in GKE control plane versions 1.19 and newer. For a list of recommended authentication methods, see: https://cloud.google.com/kubernetes-engine/docs/how-to/api-server-authentication
  required final pulumi.Input<String> password,

  /// The username to use for HTTP basic authentication to the master endpoint. For clusters v1.6.0 and later, basic authentication can be disabled by leaving username unspecified (or setting it to the empty string). Warning: basic authentication is deprecated, and will be removed in GKE control plane versions 1.19 and newer. For a list of recommended authentication methods, see: https://cloud.google.com/kubernetes-engine/docs/how-to/api-server-authentication
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate': clientCertificate,
      'clientCertificateConfig':
          pulumi.Input.mapInputValue<
            ClientCertificateConfigResponse,
            Map<String, dynamic>
          >(clientCertificateConfig, (value) => value.toMap()),
      'clientKey': clientKey,
      'clusterCaCertificate': clusterCaCertificate,
      'password': password,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificate: pulumi.decodeInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientCertificateConfig: pulumi.decodeObjectInput(
        map['clientCertificateConfig'],
        ClientCertificateConfigResponse.fromMap,
      ),
      clientKey: pulumi.decodeInput(map['clientKey'], pulumi.decodeString),
      clusterCaCertificate: pulumi.decodeInput(
        map['clusterCaCertificate'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
