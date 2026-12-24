import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_backup_rule_response.dart';
import 'azure_retention_rule_response.dart';

/// Rule based backup policy
class const BackupPolicyResponse({
  /// Type of datasource for the backup management
  required final pulumi.Input<List<String>> datasourceTypes,

  /// Expected value is 'BackupPolicy'.
  required final pulumi.Input<String> objectType,

  /// Policy rule dictionary that contains rules for each backuptype i.e Full/Incremental/Logs etc
  required final pulumi.Input<List<dynamic>> policyRules,
}) {
  /// Typed view of [policyRules].
  pulumi.Output<List<BackupPolicyResponsePolicyRulesUnion>>
  get policyRulesValue =>
      policyRules.toOutput().apply<List<BackupPolicyResponsePolicyRulesUnion>>(
        (items) => pulumi.decodeList<BackupPolicyResponsePolicyRulesUnion>(
          items,
          BackupPolicyResponsePolicyRulesUnion.fromValue,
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
sealed class BackupPolicyResponsePolicyRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BackupPolicyResponsePolicyRulesUnion item => item,
    AzureBackupRuleResponse item =>
      BackupPolicyResponsePolicyRulesUnionAsAzureBackupRuleResponse(item),
    AzureRetentionRuleResponse item =>
      BackupPolicyResponsePolicyRulesUnionAsAzureRetentionRuleResponse(item),
    Map map => pulumi.decodeObject(
      map,
      BackupPolicyResponsePolicyRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid BackupPolicyResponsePolicyRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['objectType']) {
    'AzureBackupRule' =>
      BackupPolicyResponsePolicyRulesUnionAsAzureBackupRuleResponse(
        AzureBackupRuleResponse.fromMap(map),
      ),
    'AzureRetentionRule' =>
      BackupPolicyResponsePolicyRulesUnionAsAzureRetentionRuleResponse(
        AzureRetentionRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown BackupPolicyResponsePolicyRulesUnion discriminator',
    ),
  };
}

final class const BackupPolicyResponsePolicyRulesUnionAsAzureBackupRuleResponse(
  final AzureBackupRuleResponse value,
) extends BackupPolicyResponsePolicyRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'AzureBackupRule',
    ...value.toMap(),
  };
}

final class const BackupPolicyResponsePolicyRulesUnionAsAzureRetentionRuleResponse(
  final AzureRetentionRuleResponse value,
) extends BackupPolicyResponsePolicyRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'AzureRetentionRule',
    ...value.toMap(),
  };
}
