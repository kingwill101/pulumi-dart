// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getHybridRunbookWorker.
class const GetHybridRunbookWorkerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets the assigned machine IP address.
  final String? ip,

  /// Last Heartbeat from the Worker
  final String? lastSeenDateTime,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Gets or sets the registration time of the worker machine.
  final String? registeredDateTime,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Azure Resource Manager Id for a virtual machine.
  final String? vmResourceId,

  /// Name of the HybridWorker.
  final String? workerName,

  /// Type of the HybridWorker.
  final String? workerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'ip': ?ip,
      'lastSeenDateTime': ?lastSeenDateTime,
      'location': ?location,
      'name': ?name,
      'registeredDateTime': ?registeredDateTime,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vmResourceId': ?vmResourceId,
      'workerName': ?workerName,
      'workerType': ?workerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ip: pulumi.decodeOptional(map['ip'], pulumi.decodeString),
      lastSeenDateTime: pulumi.decodeOptional(
        map['lastSeenDateTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      registeredDateTime: pulumi.decodeOptional(
        map['registeredDateTime'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vmResourceId: pulumi.decodeOptional(
        map['vmResourceId'],
        pulumi.decodeString,
      ),
      workerName: pulumi.decodeOptional(map['workerName'], pulumi.decodeString),
      workerType: pulumi.decodeOptional(map['workerType'], pulumi.decodeString),
    );
  }
}
