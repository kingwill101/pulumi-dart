// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBackupPolicy.
class const GetBackupPolicyResult({
  /// The name of the NetApp account in which the NetApp Policy exists.
  final String? accountName,

  /// The number of daily backups to keep.
  final int? dailyBackupsToKeep,

  /// Whether the Backup Policy is enabled.
  final bool? enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// NetApp Backup Policy location.
  final String? location,

  /// The number of monthly backups to keep.
  final int? monthlyBackupsToKeep,
  final String? name,
  final String? resourceGroupName,

  /// List of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The number of weekly backups to keep.
  final int? weeklyBackupsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'dailyBackupsToKeep': ?dailyBackupsToKeep,
      'enabled': ?enabled,
      'id': ?id,
      'location': ?location,
      'monthlyBackupsToKeep': ?monthlyBackupsToKeep,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'weeklyBackupsToKeep': ?weeklyBackupsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      dailyBackupsToKeep: pulumi.decodeOptional(
        map['dailyBackupsToKeep'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      monthlyBackupsToKeep: pulumi.decodeOptional(
        map['monthlyBackupsToKeep'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      weeklyBackupsToKeep: pulumi.decodeOptional(
        map['weeklyBackupsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
