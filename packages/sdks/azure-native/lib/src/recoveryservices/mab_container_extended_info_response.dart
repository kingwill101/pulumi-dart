// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information of the container.
class const MabContainerExtendedInfoResponse({
  /// Type of backup items associated with this container.
  final pulumi.Input<String?>? backupItemType,

  /// List of backup items associated with this container.
  final pulumi.Input<List<String>?>? backupItems,

  /// Latest backup status of this container.
  final pulumi.Input<String?>? lastBackupStatus,

  /// Time stamp when this container was refreshed.
  final pulumi.Input<String?>? lastRefreshedAt,

  /// Backup policy associated with this container.
  final pulumi.Input<String?>? policyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupItemType': ?backupItemType,
      'backupItems': ?backupItems,
      'lastBackupStatus': ?lastBackupStatus,
      'lastRefreshedAt': ?lastRefreshedAt,
      'policyName': ?policyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupItemType: pulumi.decodeOptionalInput(
        map['backupItemType'],
        pulumi.decodeString,
      ),
      backupItems: pulumi.decodeOptionalInput(
        map['backupItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastBackupStatus: pulumi.decodeOptionalInput(
        map['lastBackupStatus'],
        pulumi.decodeString,
      ),
      lastRefreshedAt: pulumi.decodeOptionalInput(
        map['lastRefreshedAt'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
    );
  }
}
