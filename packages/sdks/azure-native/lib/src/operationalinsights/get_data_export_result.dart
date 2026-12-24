// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataExport.
class const GetDataExportResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The latest data export rule modification time.
  final String? createdDate,

  /// The data export rule ID.
  final String? dataExportId,

  /// Active when enabled.
  final bool? enable,

  /// Optional. Allows to define an Event Hub name. Not applicable when destination is Storage Account.
  final String? eventHubName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Date and time when the export was last modified.
  final String? lastModifiedDate,

  /// The name of the resource
  final String? name,

  /// The destination resource ID. This can be copied from the Properties entry of the destination resource in Azure.
  final String? resourceId,

  /// An array of tables to export, for example: [“Heartbeat, SecurityEvent”].
  final List<String>? tableNames,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'dataExportId': ?dataExportId,
      'enable': ?enable,
      'eventHubName': ?eventHubName,
      'id': ?id,
      'lastModifiedDate': ?lastModifiedDate,
      'name': ?name,
      'resourceId': ?resourceId,
      'tableNames': ?tableNames,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      dataExportId: pulumi.decodeOptional(
        map['dataExportId'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptional(map['enable'], pulumi.decodeBool),
      eventHubName: pulumi.decodeOptional(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedDate: pulumi.decodeOptional(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      tableNames: pulumi.decodeOptional(
        map['tableNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
