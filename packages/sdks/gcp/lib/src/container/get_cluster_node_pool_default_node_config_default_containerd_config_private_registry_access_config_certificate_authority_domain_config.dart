// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_default_node_config_default_containerd_config_private_registry_access_config_certificate_authority_domain_config_gcp_secret_manager_certificate_config.dart';

class const GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig({
  /// List of fully-qualified-domain-names. IPv4s and port specification are supported.
  required final pulumi.Input<List<String>> fqdns,

  /// Parameters for configuring a certificate hosted in GCP SecretManager.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfigGcpSecretManagerCertificateConfig
    >
  >
  gcpSecretManagerCertificateConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdns': fqdns,
      'gcpSecretManagerCertificateConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfigGcpSecretManagerCertificateConfig
            >,
            List<Map<String, dynamic>>
          >(
            gcpSecretManagerCertificateConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfigGcpSecretManagerCertificateConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdns: pulumi.decodeInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gcpSecretManagerCertificateConfigs: pulumi.decodeInput(
        map['gcpSecretManagerCertificateConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfigGcpSecretManagerCertificateConfig
              .fromMap,
        ),
      ),
    );
  }
}
