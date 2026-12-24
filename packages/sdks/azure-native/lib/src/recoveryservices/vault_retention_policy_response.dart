import 'package:pulumi/pulumi.dart' as pulumi;

import 'long_term_retention_policy_response.dart';
import 'simple_retention_policy_response.dart';

/// Vault retention policy for AzureFileShare
class const VaultRetentionPolicyResponse({
  required final pulumi.Input<int> snapshotRetentionInDays,

  /// Base class for retention policy.
  required final pulumi.Input<dynamic> vaultRetention,
}) {
  /// Typed view of [vaultRetention].
  pulumi.Output<VaultRetentionPolicyResponseVaultRetentionUnion>
  get vaultRetentionValue =>
      pulumi.decodeUnionInput<VaultRetentionPolicyResponseVaultRetentionUnion>(
        vaultRetention,
        VaultRetentionPolicyResponseVaultRetentionUnion.fromValue,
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
sealed class VaultRetentionPolicyResponseVaultRetentionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VaultRetentionPolicyResponseVaultRetentionUnion item => item,
    LongTermRetentionPolicyResponse item =>
      VaultRetentionPolicyResponseVaultRetentionUnionAsLongTermRetentionPolicyResponse(
        item,
      ),
    SimpleRetentionPolicyResponse item =>
      VaultRetentionPolicyResponseVaultRetentionUnionAsSimpleRetentionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VaultRetentionPolicyResponseVaultRetentionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VaultRetentionPolicyResponseVaultRetentionUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      VaultRetentionPolicyResponseVaultRetentionUnionAsLongTermRetentionPolicyResponse(
        LongTermRetentionPolicyResponse.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      VaultRetentionPolicyResponseVaultRetentionUnionAsSimpleRetentionPolicyResponse(
        SimpleRetentionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VaultRetentionPolicyResponseVaultRetentionUnion discriminator',
    ),
  };
}

final class const VaultRetentionPolicyResponseVaultRetentionUnionAsLongTermRetentionPolicyResponse(
  final LongTermRetentionPolicyResponse value,
) extends VaultRetentionPolicyResponseVaultRetentionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const VaultRetentionPolicyResponseVaultRetentionUnionAsSimpleRetentionPolicyResponse(
  final SimpleRetentionPolicyResponse value,
) extends VaultRetentionPolicyResponseVaultRetentionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}
