// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_item_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWorkspaceManagerAssignment.
class const GetWorkspaceManagerAssignmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource Etag.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// List of resources included in this workspace manager assignment
  final List<AssignmentItemResponse>? items,

  /// The time the last job associated to this assignment ended at
  final String? lastJobEndTime,

  /// State of the last job associated to this assignment
  final String? lastJobProvisioningState,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The resource name of the workspace manager group targeted by the workspace manager assignment
  final String? targetResourceName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'items': ?switch (items) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<AssignmentItemResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'lastJobEndTime': ?lastJobEndTime,
      'lastJobProvisioningState': ?lastJobProvisioningState,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'targetResourceName': ?targetResourceName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      items: pulumi.decodeOptional(
        map['items'],
        (value) =>
            pulumi.decodeObjectList(value, AssignmentItemResponse.fromMap),
      ),
      lastJobEndTime: pulumi.decodeOptional(
        map['lastJobEndTime'],
        pulumi.decodeString,
      ),
      lastJobProvisioningState: pulumi.decodeOptional(
        map['lastJobProvisioningState'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetResourceName: pulumi.decodeOptional(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
