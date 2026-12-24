import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_backup_rule.dart';
import 'azure_retention_rule.dart';

/// Rule based backup policy
class const BackupPolicy({
  /// Type of datasource for the backup management
  required final pulumi.Input<List<String>> datasourceTypes,

  /// Expected value is 'BackupPolicy'.
  required final pulumi.Input<String> objectType,

  /// Policy rule dictionary that contains rules for each backuptype i.e Full/Incremental/Logs etc
  required final pulumi.Input<List<dynamic>> policyRules,
}) {
  /// Typed view of [policyRules].
  pulumi.Output<List<BackupPolicyPolicyRulesUnion>> get policyRulesValue =>
      policyRules.toOutput().apply<List<BackupPolicyPolicyRulesUnion>>(
        (items) => pulumi.decodeList<BackupPolicyPolicyRulesUnion>(
          items,
          BackupPolicyPolicyRulesUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasourceTypes': datasourceTypes,
      'objectType': objectType,
      'policyRules': policyRules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasourceTypes: pulumi.decodeInput(
        map['datasourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      policyRules: pulumi.decodeInput(
        map['policyRules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'objectType' wire property.
sealed class BackupPolicyPolicyRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BackupPolicyPolicyRulesUnion item => item,
    AzureBackupRule item => BackupPolicyPolicyRulesUnionAsAzureBackupRule(item),
    AzureRetentionRule item => BackupPolicyPolicyRulesUnionAsAzureRetentionRule(
      item,
    ),
    Map map => pulumi.decodeObject(map, BackupPolicyPolicyRulesUnion.fromMap),
    _ => throw FormatException('Invalid BackupPolicyPolicyRulesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['objectType']) {
    'AzureBackupRule' => BackupPolicyPolicyRulesUnionAsAzureBackupRule(
      AzureBackupRule.fromMap(map),
    ),
    'AzureRetentionRule' => BackupPolicyPolicyRulesUnionAsAzureRetentionRule(
      AzureRetentionRule.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown BackupPolicyPolicyRulesUnion discriminator',
    ),
  };
}

final class const BackupPolicyPolicyRulesUnionAsAzureBackupRule(
  final AzureBackupRule value,
) extends BackupPolicyPolicyRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'AzureBackupRule',
    ...value.toMap(),
  };
}

final class const BackupPolicyPolicyRulesUnionAsAzureRetentionRule(
  final AzureRetentionRule value,
) extends BackupPolicyPolicyRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'AzureRetentionRule',
    ...value.toMap(),
  };
}
