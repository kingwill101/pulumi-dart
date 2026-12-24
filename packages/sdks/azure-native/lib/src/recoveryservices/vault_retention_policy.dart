import 'package:pulumi/pulumi.dart' as pulumi;

import 'long_term_retention_policy.dart';
import 'simple_retention_policy.dart';

/// Vault retention policy for AzureFileShare
class const VaultRetentionPolicy({
  required final pulumi.Input<int> snapshotRetentionInDays,

  /// Base class for retention policy.
  required final pulumi.Input<dynamic> vaultRetention,
}) {
  /// Typed view of [vaultRetention].
  pulumi.Output<VaultRetentionPolicyVaultRetentionUnion>
  get vaultRetentionValue =>
      pulumi.decodeUnionInput<VaultRetentionPolicyVaultRetentionUnion>(
        vaultRetention,
        VaultRetentionPolicyVaultRetentionUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snapshotRetentionInDays': snapshotRetentionInDays,
      'vaultRetention': vaultRetention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotRetentionInDays: pulumi.decodeInput(
        map['snapshotRetentionInDays'],
        pulumi.decodeInt,
      ),
      vaultRetention: pulumi.decodeInput(
        map['vaultRetention'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class VaultRetentionPolicyVaultRetentionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VaultRetentionPolicyVaultRetentionUnion item => item,
    LongTermRetentionPolicy item =>
      VaultRetentionPolicyVaultRetentionUnionAsLongTermRetentionPolicy(item),
    SimpleRetentionPolicy item =>
      VaultRetentionPolicyVaultRetentionUnionAsSimpleRetentionPolicy(item),
    Map map => pulumi.decodeObject(
      map,
      VaultRetentionPolicyVaultRetentionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VaultRetentionPolicyVaultRetentionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['retentionPolicyType']) {
        'LongTermRetentionPolicy' =>
          VaultRetentionPolicyVaultRetentionUnionAsLongTermRetentionPolicy(
            LongTermRetentionPolicy.fromMap(map),
          ),
        'SimpleRetentionPolicy' =>
          VaultRetentionPolicyVaultRetentionUnionAsSimpleRetentionPolicy(
            SimpleRetentionPolicy.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown VaultRetentionPolicyVaultRetentionUnion discriminator',
        ),
      };
}

final class const VaultRetentionPolicyVaultRetentionUnionAsLongTermRetentionPolicy(
  final LongTermRetentionPolicy value,
) extends VaultRetentionPolicyVaultRetentionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const VaultRetentionPolicyVaultRetentionUnionAsSimpleRetentionPolicy(
  final SimpleRetentionPolicy value,
) extends VaultRetentionPolicyVaultRetentionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}
