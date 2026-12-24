// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VaultNotifications resources.
class const VaultNotificationsState({
  /// ARN of the vault.
  final pulumi.Input<String?>? backupVaultArn,

  /// Array of events that indicate the status of jobs to back up resources to the backup vault.
  final pulumi.Input<List<String>?>? backupVaultEvents,

  /// Name of the backup vault to add notifications for.
  final pulumi.Input<String?>? backupVaultName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN that specifies the topic for a backup vault’s events
  final pulumi.Input<String?>? snsTopicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultArn': ?backupVaultArn,
      'backupVaultEvents': ?backupVaultEvents,
      'backupVaultName': ?backupVaultName,
      'region': ?region,
      'snsTopicArn': ?snsTopicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultArn: pulumi.decodeOptionalInput(
        map['backupVaultArn'],
        pulumi.decodeString,
      ),
      backupVaultEvents: pulumi.decodeOptionalInput(
        map['backupVaultEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backupVaultName: pulumi.decodeOptionalInput(
        map['backupVaultName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snsTopicArn: pulumi.decodeOptionalInput(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
