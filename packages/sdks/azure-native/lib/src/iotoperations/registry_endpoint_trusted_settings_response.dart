import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_trusted_signing_key_config_map_response.dart';
import 'registry_endpoint_trusted_signing_key_secret_response.dart';

/// RegistryEndpointTrustedSettings properties
class const RegistryEndpointTrustedSettingsResponse({
  /// The trust properties for the registry endpoint.
  required final pulumi.Input<dynamic> trustedSigningKeys,
}) {
  /// Typed view of [trustedSigningKeys].
  pulumi.Output<RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion>
  get trustedSigningKeysValue =>
      pulumi.decodeUnionInput<
        RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion
      >(
        trustedSigningKeys,
        RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion
            .fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'trustedSigningKeys': trustedSigningKeys};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trustedSigningKeys: pulumi.decodeInput(
        map['trustedSigningKeys'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion item => item,
    RegistryEndpointTrustedSigningKeyConfigMapResponse item =>
      RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeyConfigMapResponse(
        item,
      ),
    RegistryEndpointTrustedSigningKeySecretResponse item =>
      RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeySecretResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ConfigMap' =>
      RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeyConfigMapResponse(
        RegistryEndpointTrustedSigningKeyConfigMapResponse.fromMap(map),
      ),
    'Secret' =>
      RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeySecretResponse(
        RegistryEndpointTrustedSigningKeySecretResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion discriminator',
    ),
  };
}

final class const RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeyConfigMapResponse(
  final RegistryEndpointTrustedSigningKeyConfigMapResponse value,
) extends RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ConfigMap', ...value.toMap()};
}

final class const RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeySecretResponse(
  final RegistryEndpointTrustedSigningKeySecretResponse value,
) extends RegistryEndpointTrustedSettingsResponseTrustedSigningKeysUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Secret', ...value.toMap()};
}
