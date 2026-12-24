// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_networksecurity_v1beta1_certificate_provider.dart';
import 'mtlspolicy_networksecurity_v1beta1.dart';

/// {@template pulumi_networksecurity_v1beta1_server_tls_policy_networksecurity_v1beta1_args_doc}
/// The set of arguments for ServerTlsPolicy.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_server_tls_policy_networksecurity_v1beta1_args_doc}
class const ServerTlsPolicyNetworksecurityV1beta1Args({
  /// This field applies only for Traffic Director policies. It is must be set to false for external HTTPS load balancer policies. Determines if server allows plaintext connections. If set to true, server allows plain text connections. By default, it is set to false. This setting is not exclusive of other encryption modes. For example, if `allow_open` and `mtls_policy` are set, server allows both plain text and mTLS connections. See documentation of other encryption modes to confirm compatibility. Consider using it if you wish to upgrade in place your deployment to TLS while having mixed TLS and non-TLS traffic reaching port :80.
  final pulumi.Input<bool?>? allowOpen,

  /// Free-text description of the resource.
  final pulumi.Input<String?>? description,

  /// Set of label tags associated with the resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// This field is required if the policy is used with external HTTPS load balancers. This field can be empty for Traffic Director. Defines a mechanism to provision peer validation certificates for peer to peer authentication (Mutual TLS - mTLS). If not specified, client certificate will not be requested. The connection is treated as TLS and not mTLS. If `allow_open` and `mtls_policy` are set, server allows both plain text and mTLS connections.
  final pulumi.Input<MTLSPolicyNetworksecurityV1beta1?>? mtlsPolicy,

  /// Name of the ServerTlsPolicy resource. It matches the pattern `projects/*/locations/{location}/serverTlsPolicies/{server_tls_policy}`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional if policy is to be used with Traffic Director. For external HTTPS load balancer must be empty. Defines a mechanism to provision server identity (public and private keys). Cannot be combined with `allow_open` as a permissive mode that allows both plain text and TLS is not supported.
  final pulumi.Input<GoogleCloudNetworksecurityV1beta1CertificateProvider?>?
  serverCertificate,

  /// Required. Short name of the ServerTlsPolicy resource to be created. This value should be 1-63 characters long, containing only letters, numbers, hyphens, and underscores, and should not start with a number. E.g. "server_mtls_policy".
  required final pulumi.Input<String> serverTlsPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowOpen': ?allowOpen,
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'mtlsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MTLSPolicyNetworksecurityV1beta1,
            Map<String, dynamic>
          >(mtlsPolicy, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'serverCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudNetworksecurityV1beta1CertificateProvider,
            Map<String, dynamic>
          >(serverCertificate, (value) => value.toMap()),
      'serverTlsPolicyId': serverTlsPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowOpen: pulumi.decodeOptionalInput(
        map['allowOpen'],
        pulumi.decodeBool,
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
      mtlsPolicy: pulumi.decodeOptionalObjectInput(
        map['mtlsPolicy'],
        MTLSPolicyNetworksecurityV1beta1.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serverCertificate: pulumi.decodeOptionalObjectInput(
        map['serverCertificate'],
        GoogleCloudNetworksecurityV1beta1CertificateProvider.fromMap,
      ),
      serverTlsPolicyId: pulumi.decodeInput(
        map['serverTlsPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
