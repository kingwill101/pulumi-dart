// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_networksecurity_v1_certificate_provider.dart';
import 'validation_ca.dart';

/// {@template pulumi_networksecurity_v1_client_tls_policy_args_doc}
/// The set of arguments for ClientTlsPolicy.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1_client_tls_policy_args_doc}
class const ClientTlsPolicyArgs({
  /// Optional. Defines a mechanism to provision client identity (public and private keys) for peer to peer authentication. The presence of this dictates mTLS.
  final pulumi.Input<GoogleCloudNetworksecurityV1CertificateProvider?>?
  clientCertificate,

  /// Required. Short name of the ClientTlsPolicy resource to be created. This value should be 1-63 characters long, containing only letters, numbers, hyphens, and underscores, and should not start with a number. E.g. "client_mtls_policy".
  required final pulumi.Input<String> clientTlsPolicyId,

  /// Optional. Free-text description of the resource.
  final pulumi.Input<String?>? description,

  /// Optional. Set of label tags associated with the resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Name of the ClientTlsPolicy resource. It matches the pattern `projects/*/locations/{location}/clientTlsPolicies/{client_tls_policy}`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. Defines the mechanism to obtain the Certificate Authority certificate to validate the server certificate. If empty, client does not validate the server certificate.
  final pulumi.Input<List<ValidationCA>?>? serverValidationCa,

  /// Optional. Server Name Indication string to present to the server during TLS handshake. E.g: "secure.example.com".
  final pulumi.Input<String?>? sni,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudNetworksecurityV1CertificateProvider,
            Map<String, dynamic>
          >(clientCertificate, (value) => value.toMap()),
      'clientTlsPolicyId': clientTlsPolicyId,
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'serverValidationCa':
          ?pulumi.Input.mapOptionalInputValue<
            List<ValidationCA>,
            List<Map<String, dynamic>>
          >(
            serverValidationCa,
            (value) =>
                pulumi.Input.encodeList<ValidationCA, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sni': ?sni,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificate: pulumi.decodeOptionalObjectInput(
        map['clientCertificate'],
        GoogleCloudNetworksecurityV1CertificateProvider.fromMap,
      ),
      clientTlsPolicyId: pulumi.decodeInput(
        map['clientTlsPolicyId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serverValidationCa: pulumi.decodeOptionalInput(
        map['serverValidationCa'],
        (value) => pulumi.decodeObjectList(value, ValidationCA.fromMap),
      ),
      sni: pulumi.decodeOptionalInput(map['sni'], pulumi.decodeString),
    );
  }
}
