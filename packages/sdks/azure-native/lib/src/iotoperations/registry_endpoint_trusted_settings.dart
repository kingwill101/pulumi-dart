import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_trusted_signing_key_config_map.dart';
import 'registry_endpoint_trusted_signing_key_secret.dart';

/// RegistryEndpointTrustedSettings properties
class const RegistryEndpointTrustedSettings({
  /// The trust properties for the registry endpoint.
  required final pulumi.Input<dynamic> trustedSigningKeys,
}) {
  /// Typed view of [trustedSigningKeys].
  pulumi.Output<RegistryEndpointTrustedSettingsTrustedSigningKeysUnion>
  get trustedSigningKeysValue => pulumi
      .decodeUnionInput<RegistryEndpointTrustedSettingsTrustedSigningKeysUnion>(
        trustedSigningKeys,
        RegistryEndpointTrustedSettingsTrustedSigningKeysUnion.fromValue,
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
sealed class RegistryEndpointTrustedSettingsTrustedSigningKeysUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RegistryEndpointTrustedSettingsTrustedSigningKeysUnion item => item,
    RegistryEndpointTrustedSigningKeyConfigMap item =>
      RegistryEndpointTrustedSettingsTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeyConfigMap(
        item,
      ),
    RegistryEndpointTrustedSigningKeySecret item =>
      RegistryEndpointTrustedSettingsTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeySecret(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RegistryEndpointTrustedSettingsTrustedSigningKeysUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RegistryEndpointTrustedSettingsTrustedSigningKeysUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ConfigMap' =>
      RegistryEndpointTrustedSettingsTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeyConfigMap(
        RegistryEndpointTrustedSigningKeyConfigMap.fromMap(map),
      ),
    'Secret' =>
      RegistryEndpointTrustedSettingsTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeySecret(
        RegistryEndpointTrustedSigningKeySecret.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RegistryEndpointTrustedSettingsTrustedSigningKeysUnion discriminator',
    ),
  };
}

final class const RegistryEndpointTrustedSettingsTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeyConfigMap(
  final RegistryEndpointTrustedSigningKeyConfigMap value,
) extends RegistryEndpointTrustedSettingsTrustedSigningKeysUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ConfigMap', ...value.toMap()};
}

final class const RegistryEndpointTrustedSettingsTrustedSigningKeysUnionAsRegistryEndpointTrustedSigningKeySecret(
  final RegistryEndpointTrustedSigningKeySecret value,
) extends RegistryEndpointTrustedSettingsTrustedSigningKeysUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Secret', ...value.toMap()};
}
