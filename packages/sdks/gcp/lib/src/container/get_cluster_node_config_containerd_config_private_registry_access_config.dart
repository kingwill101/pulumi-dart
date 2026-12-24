// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_config_containerd_config_private_registry_access_config_certificate_authority_domain_config.dart';

class const GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfig({
  /// Parameters for configuring CA certificate and domains.
  required final pulumi.Input<
    List<
      GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig
    >
  >
  certificateAuthorityDomainConfigs,

  /// Whether or not private registries are configured.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityDomainConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig
            >,
            List<Map<String, dynamic>>
          >(
            certificateAuthorityDomainConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityDomainConfigs: pulumi.decodeInput(
        map['certificateAuthorityDomainConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig
              .fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
