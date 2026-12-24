// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_acssbackup_connection_args_doc}
/// The set of arguments for ACSSBackupConnection.
/// {@endtemplate}
/// {@macro pulumi_workloads_acssbackup_connection_args_doc}
class const ACSSBackupConnectionArgs({
  /// Information about the recovery services vault and backup policy used for backup.
  final pulumi.Input<dynamic>? backupData,

  /// The name of the backup connection resource of virtual instance for SAP.
  final pulumi.Input<String?>? backupName,

  /// The name of the connector resource
  required final pulumi.Input<String> connectorName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupData': ?backupData,
      'backupName': ?backupName,
      'connectorName': connectorName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupData: pulumi.decodeOptionalInput(
        map['backupData'],
        (value) => value,
      ),
      backupName: pulumi.decodeOptionalInput(
        map['backupName'],
        pulumi.decodeString,
      ),
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
