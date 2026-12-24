// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_networksecurity_v1beta1_certificate_provider_response.dart';
import 'mtlspolicy_response_networksecurity_v1beta1.dart';

/// Result data returned by getServerTlsPolicy.
class const GetServerTlsPolicyNetworksecurityV1beta1Result({
  /// This field applies only for Traffic Director policies. It is must be set to false for external HTTPS load balancer policies. Determines if server allows plaintext connections. If set to true, server allows plain text connections. By default, it is set to false. This setting is not exclusive of other encryption modes. For example, if `allow_open` and `mtls_policy` are set, server allows both plain text and mTLS connections. See documentation of other encryption modes to confirm compatibility. Consider using it if you wish to upgrade in place your deployment to TLS while having mixed TLS and non-TLS traffic reaching port :80.
  final bool? allowOpen,

  /// The timestamp when the resource was created.
  final String? createTime,

  /// Free-text description of the resource.
  final String? description,

  /// Set of label tags associated with the resource.
  final Map<String, String>? labels,

  /// This field is required if the policy is used with external HTTPS load balancers. This field can be empty for Traffic Director. Defines a mechanism to provision peer validation certificates for peer to peer authentication (Mutual TLS - mTLS). If not specified, client certificate will not be requested. The connection is treated as TLS and not mTLS. If `allow_open` and `mtls_policy` are set, server allows both plain text and mTLS connections.
  final MTLSPolicyResponseNetworksecurityV1beta1? mtlsPolicy,

  /// Name of the ServerTlsPolicy resource. It matches the pattern `projects/*/locations/{location}/serverTlsPolicies/{server_tls_policy}`
  final String? name,

  /// Optional if policy is to be used with Traffic Director. For external HTTPS load balancer must be empty. Defines a mechanism to provision server identity (public and private keys). Cannot be combined with `allow_open` as a permissive mode that allows both plain text and TLS is not supported.
  final GoogleCloudNetworksecurityV1beta1CertificateProviderResponse?
  serverCertificate,

  /// The timestamp when the resource was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowOpen': ?allowOpen,
      'createTime': ?createTime,
      'description': ?description,
      'labels': ?labels,
      'mtlsPolicy': ?mtlsPolicy?.toMap(),
      'name': ?name,
      'serverCertificate': ?serverCertificate?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowOpen: pulumi.decodeOptional(map['allowOpen'], pulumi.decodeBool),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mtlsPolicy: pulumi.decodeNullableObject(
        map['mtlsPolicy'],
        MTLSPolicyResponseNetworksecurityV1beta1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serverCertificate: pulumi.decodeNullableObject(
        map['serverCertificate'],
        GoogleCloudNetworksecurityV1beta1CertificateProviderResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
