// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_networksecurity_v1beta1_certificate_provider_response.dart';
import 'validation_caresponse_networksecurity_v1beta1.dart';

/// Result data returned by getClientTlsPolicy.
class const GetClientTlsPolicyNetworksecurityV1beta1Result({
  /// Optional. Defines a mechanism to provision client identity (public and private keys) for peer to peer authentication. The presence of this dictates mTLS.
  final GoogleCloudNetworksecurityV1beta1CertificateProviderResponse?
  clientCertificate,

  /// The timestamp when the resource was created.
  final String? createTime,

  /// Optional. Free-text description of the resource.
  final String? description,

  /// Optional. Set of label tags associated with the resource.
  final Map<String, String>? labels,

  /// Name of the ClientTlsPolicy resource. It matches the pattern `projects/*/locations/{location}/clientTlsPolicies/{client_tls_policy}`
  final String? name,

  /// Optional. Defines the mechanism to obtain the Certificate Authority certificate to validate the server certificate. If empty, client does not validate the server certificate.
  final List<ValidationCAResponseNetworksecurityV1beta1>? serverValidationCa,

  /// Optional. Server Name Indication string to present to the server during TLS handshake. E.g: "secure.example.com".
  final String? sni,

  /// The timestamp when the resource was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate': ?clientCertificate?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'labels': ?labels,
      'name': ?name,
      'serverValidationCa': ?switch (serverValidationCa) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ValidationCAResponseNetworksecurityV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sni': ?sni,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificate: pulumi.decodeNullableObject(
        map['clientCertificate'],
        GoogleCloudNetworksecurityV1beta1CertificateProviderResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serverValidationCa: pulumi.decodeOptional(
        map['serverValidationCa'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidationCAResponseNetworksecurityV1beta1.fromMap,
        ),
      ),
      sni: pulumi.decodeOptional(map['sni'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
