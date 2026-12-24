// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backup_vault_notifications_vault_notifications_args_doc}
/// The set of arguments for VaultNotifications.
/// {@endtemplate}
/// {@macro pulumi_backup_vault_notifications_vault_notifications_args_doc}
class const VaultNotificationsArgs({
  /// Array of events that indicate the status of jobs to back up resources to the backup vault.
  required final pulumi.Input<List<String>> backupVaultEvents,

  /// Name of the backup vault to add notifications for.
  required final pulumi.Input<String> backupVaultName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN that specifies the topic for a backup vault’s events
  required final pulumi.Input<String> snsTopicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultEvents': backupVaultEvents,
      'backupVaultName': backupVaultName,
      'region': ?region,
      'snsTopicArn': snsTopicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultEvents: pulumi.decodeInput(
        map['backupVaultEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupVaultName: pulumi.decodeInput(
        map['backupVaultName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snsTopicArn: pulumi.decodeInput(map['snsTopicArn'], pulumi.decodeString),
    );
  }
}
