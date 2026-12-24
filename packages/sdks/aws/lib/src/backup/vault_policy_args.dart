// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backup_vault_policy_vault_policy_args_doc}
/// The set of arguments for VaultPolicy.
/// {@endtemplate}
/// {@macro pulumi_backup_vault_policy_vault_policy_args_doc}
class const VaultPolicyArgs({
  /// Name of the backup vault to add policy for.
  required final pulumi.Input<String> backupVaultName,

  /// Backup vault access policy document in JSON format.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultName': backupVaultName,
      'policy': policy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultName: pulumi.decodeInput(
        map['backupVaultName'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
