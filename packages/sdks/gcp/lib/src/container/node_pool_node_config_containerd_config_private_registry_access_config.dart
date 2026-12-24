// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_containerd_config_private_registry_access_config_certificate_authority_domain_config.dart';

class const NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig({
  /// Parameters for configuring CA certificate and domains.
  final pulumi.Input<
    List<
      NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig
    >?
  >?
  certificateAuthorityDomainConfigs,

  /// Whether or not private registries are configured.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityDomainConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig
            >,
            List<Map<String, dynamic>>
          >(
            certificateAuthorityDomainConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityDomainConfigs: pulumi.decodeOptionalInput(
        map['certificateAuthorityDomainConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfigCertificateAuthorityDomainConfig
              .fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
