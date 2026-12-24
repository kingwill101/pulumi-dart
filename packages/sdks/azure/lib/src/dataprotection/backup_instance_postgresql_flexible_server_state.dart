// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BackupInstancePostgresqlFlexibleServer resources.
class const BackupInstancePostgresqlFlexibleServerState({
  /// The ID of the Backup Policy.
  final pulumi.Input<String?>? backupPolicyId,

  /// The location of the source database. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Backup Instance for the PostgreSQL Flexible Server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The protection state of the Backup Instance PostgreSQL Flexible Server.
  final pulumi.Input<String?>? protectionState,

  /// The ID of the source server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serverId,

  /// The ID of the Backup Vault within which the PostgreSQL Flexible Server Backup Instance should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': ?backupPolicyId,
      'location': ?location,
      'name': ?name,
      'protectionState': ?protectionState,
      'serverId': ?serverId,
      'vaultId': ?vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeOptionalInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeOptionalInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
