// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_backup_policy_args_doc}
/// The set of arguments for BackupPolicy.
/// {@endtemplate}
/// {@macro pulumi_netapp_backup_policy_args_doc}
class const BackupPolicyArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// Backup policy Name which uniquely identify backup policy.
  final pulumi.Input<String?>? backupPolicyName,

  /// Daily backups count to keep
  final pulumi.Input<int?>? dailyBackupsToKeep,

  /// The property to decide policy is enabled or not
  final pulumi.Input<bool?>? enabled,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Monthly backups count to keep
  final pulumi.Input<int?>? monthlyBackupsToKeep,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Weekly backups count to keep
  final pulumi.Input<int?>? weeklyBackupsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'backupPolicyName': ?backupPolicyName,
      'dailyBackupsToKeep': ?dailyBackupsToKeep,
      'enabled': ?enabled,
      'location': ?location,
      'monthlyBackupsToKeep': ?monthlyBackupsToKeep,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'weeklyBackupsToKeep': ?weeklyBackupsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      backupPolicyName: pulumi.decodeOptionalInput(
        map['backupPolicyName'],
        pulumi.decodeString,
      ),
      dailyBackupsToKeep: pulumi.decodeOptionalInput(
        map['dailyBackupsToKeep'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      monthlyBackupsToKeep: pulumi.decodeOptionalInput(
        map['monthlyBackupsToKeep'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      weeklyBackupsToKeep: pulumi.decodeOptionalInput(
        map['weeklyBackupsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
