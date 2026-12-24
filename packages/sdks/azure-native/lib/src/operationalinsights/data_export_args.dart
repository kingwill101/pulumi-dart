// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationalinsights_data_export_args_doc}
/// The set of arguments for DataExport.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_data_export_args_doc}
class const DataExportArgs({
  /// The latest data export rule modification time.
  final pulumi.Input<String?>? createdDate,

  /// The data export rule ID.
  final pulumi.Input<String?>? dataExportId,

  /// The data export rule name.
  final pulumi.Input<String?>? dataExportName,

  /// Active when enabled.
  final pulumi.Input<bool?>? enable,

  /// Optional. Allows to define an Event Hub name. Not applicable when destination is Storage Account.
  final pulumi.Input<String?>? eventHubName,

  /// Date and time when the export was last modified.
  final pulumi.Input<String?>? lastModifiedDate,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The destination resource ID. This can be copied from the Properties entry of the destination resource in Azure.
  required final pulumi.Input<String> resourceId,

  /// An array of tables to export, for example: [“Heartbeat, SecurityEvent”].
  required final pulumi.Input<List<String>> tableNames,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': ?createdDate,
      'dataExportId': ?dataExportId,
      'dataExportName': ?dataExportName,
      'enable': ?enable,
      'eventHubName': ?eventHubName,
      'lastModifiedDate': ?lastModifiedDate,
      'resourceGroupName': resourceGroupName,
      'resourceId': resourceId,
      'tableNames': tableNames,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      dataExportId: pulumi.decodeOptionalInput(
        map['dataExportId'],
        pulumi.decodeString,
      ),
      dataExportName: pulumi.decodeOptionalInput(
        map['dataExportName'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      eventHubName: pulumi.decodeOptionalInput(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      lastModifiedDate: pulumi.decodeOptionalInput(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      tableNames: pulumi.decodeInput(
        map['tableNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
