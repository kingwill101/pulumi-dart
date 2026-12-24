// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_glacier_vault_lock_vault_lock_args_doc}
/// The set of arguments for VaultLock.
/// {@endtemplate}
/// {@macro pulumi_glacier_vault_lock_vault_lock_args_doc}
class const VaultLockArgs({
  /// Boolean whether to permanently apply this Glacier Lock Policy. Once completed, this cannot be undone. If set to `false`, the Glacier Lock Policy remains in a testing mode for 24 hours. After that time, the Glacier Lock Policy is automatically removed by Glacier and the this provider resource will show as needing recreation. Changing this from `false` to `true` will show as resource recreation, which is expected. Changing this from `true` to `false` is not possible unless the Glacier Vault is recreated at the same time.
  required final pulumi.Input<bool> completeLock,

  /// Allow this provider to ignore the error returned when attempting to delete the Glacier Lock Policy. This can be used to delete or recreate the Glacier Vault via this provider, for example, if the Glacier Vault Lock policy permits that action. This should only be used in conjunction with `completeLock` being set to `true`.
  final pulumi.Input<bool?>? ignoreDeletionError,

  /// JSON string containing the IAM policy to apply as the Glacier Vault Lock policy.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the Glacier Vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completeLock': completeLock,
      'ignoreDeletionError': ?ignoreDeletionError,
      'policy': policy,
      'region': ?region,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completeLock: pulumi.decodeInput(map['completeLock'], pulumi.decodeBool),
      ignoreDeletionError: pulumi.decodeOptionalInput(
        map['ignoreDeletionError'],
        pulumi.decodeBool,
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
