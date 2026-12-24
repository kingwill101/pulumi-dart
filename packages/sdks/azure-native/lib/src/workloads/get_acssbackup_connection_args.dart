// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_acssbackup_connection_args_doc}
/// Arguments for getACSSBackupConnection.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_acssbackup_connection_args_doc}
class const GetACSSBackupConnectionArgs({
  /// The name of the backup connection resource of virtual instance for SAP.
  required final pulumi.Input<String> backupName,

  /// The name of the connector resource
  required final pulumi.Input<String> connectorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupName': backupName,
      'connectorName': connectorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupName: pulumi.decodeInput(map['backupName'], pulumi.decodeString),
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
