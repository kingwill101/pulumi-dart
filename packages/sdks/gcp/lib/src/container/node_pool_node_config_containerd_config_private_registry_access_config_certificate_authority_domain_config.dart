// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_containerd_config_private_registry_access_config_certificate_authority_domain_config_gcp_secret_manager_certificate_config.dart';

class const NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig({
  /// List of fully-qualified-domain-names. IPv4s and port specification are supported.
  required final pulumi.Input<List<String>> fqdns,

  /// Parameters for configuring a certificate hosted in GCP SecretManager.
  required final pulumi.Input<
    NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfigGcpSecretManagerCertificateConfig
  >
  gcpSecretManagerCertificateConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdns': fqdns,
      'gcpSecretManagerCertificateConfig':
          pulumi.Input.mapInputValue<
            NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfigGcpSecretManagerCertificateConfig,
            Map<String, dynamic>
          >(gcpSecretManagerCertificateConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdns: pulumi.decodeInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gcpSecretManagerCertificateConfig: pulumi.decodeObjectInput(
        map['gcpSecretManagerCertificateConfig'],
        NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfigGcpSecretManagerCertificateConfig
            .fromMap,
      ),
    );
  }
}
