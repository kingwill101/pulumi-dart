// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_key_vault_secrets_provider_secret_identity.dart';

class const KubernetesClusterKeyVaultSecretsProvider({
  /// An `secretIdentity` block is exported. The exported attributes are defined below.
  final pulumi.Input<
    List<KubernetesClusterKeyVaultSecretsProviderSecretIdentity>?
  >?
  secretIdentities,

  /// Should the secret store CSI driver on the AKS cluster be enabled?
  final pulumi.Input<bool?>? secretRotationEnabled,

  /// The interval to poll for secret rotation. This attribute is only set when `secretRotationEnabled` is true. Defaults to `2m`.
  ///
  /// &gt; **Note:** To enable`keyVaultSecretsProvider` either `secretRotationEnabled` or `secretRotationInterval` must be specified.
  final pulumi.Input<String?>? secretRotationInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterKeyVaultSecretsProviderSecretIdentity>,
            List<Map<String, dynamic>>
          >(
            secretIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterKeyVaultSecretsProviderSecretIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretRotationEnabled': ?secretRotationEnabled,
      'secretRotationInterval': ?secretRotationInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretIdentities: pulumi.decodeOptionalInput(
        map['secretIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterKeyVaultSecretsProviderSecretIdentity.fromMap,
        ),
      ),
      secretRotationEnabled: pulumi.decodeOptionalInput(
        map['secretRotationEnabled'],
        pulumi.decodeBool,
      ),
      secretRotationInterval: pulumi.decodeOptionalInput(
        map['secretRotationInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
