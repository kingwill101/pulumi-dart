// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_key_vault_secrets_provider_secret_identity.dart';

class const GetKubernetesClusterKeyVaultSecretsProvider({
  /// A `secretIdentity` block as documented below.
  required final pulumi.Input<
    List<GetKubernetesClusterKeyVaultSecretsProviderSecretIdentity>
  >
  secretIdentities,

  /// Is secret rotation enabled?
  required final pulumi.Input<bool> secretRotationEnabled,

  /// The interval to poll for secret rotation.
  required final pulumi.Input<String> secretRotationInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretIdentities':
          pulumi.Input.mapInputValue<
            List<GetKubernetesClusterKeyVaultSecretsProviderSecretIdentity>,
            List<Map<String, dynamic>>
          >(
            secretIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterKeyVaultSecretsProviderSecretIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretRotationEnabled': secretRotationEnabled,
      'secretRotationInterval': secretRotationInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretIdentities: pulumi.decodeInput(
        map['secretIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterKeyVaultSecretsProviderSecretIdentity.fromMap,
        ),
      ),
      secretRotationEnabled: pulumi.decodeInput(
        map['secretRotationEnabled'],
        pulumi.decodeBool,
      ),
      secretRotationInterval: pulumi.decodeInput(
        map['secretRotationInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
