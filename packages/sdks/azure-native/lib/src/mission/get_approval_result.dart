// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approver_response.dart';
import 'request_metadata_response.dart';
import 'system_data_response.dart';

/// Result data returned by getApproval.
class const GetApprovalResult({
  /// List of approvers for the approval request
  final List<ApproverResponse>? approvers,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Approval request creation time
  final String? createdAt,

  /// Parameter for optimizing query results
  final String? grandparentResourceId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Parameter for optimizing query results
  final String? parentResourceId,

  /// Provisioning State.
  final String? provisioningState,

  /// Request metadata for the approval request.
  final RequestMetadataResponse? requestMetadata,

  /// Approval request state change time, time at which approval request state changed from pending to approved or rejected.
  final String? stateChangedAt,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Ticket ID for the approval request
  final String? ticketId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvers': ?switch (approvers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ApproverResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'azureApiVersion': ?azureApiVersion,
      'createdAt': ?createdAt,
      'grandparentResourceId': ?grandparentResourceId,
      'id': ?id,
      'name': ?name,
      'parentResourceId': ?parentResourceId,
      'provisioningState': ?provisioningState,
      'requestMetadata': ?requestMetadata?.toMap(),
      'stateChangedAt': ?stateChangedAt,
      'systemData': ?systemData?.toMap(),
      'ticketId': ?ticketId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvers: pulumi.decodeOptional(
        map['approvers'],
        (value) => pulumi.decodeObjectList(value, ApproverResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      grandparentResourceId: pulumi.decodeOptional(
        map['grandparentResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentResourceId: pulumi.decodeOptional(
        map['parentResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requestMetadata: pulumi.decodeNullableObject(
        map['requestMetadata'],
        RequestMetadataResponse.fromMap,
      ),
      stateChangedAt: pulumi.decodeOptional(
        map['stateChangedAt'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      ticketId: pulumi.decodeOptional(map['ticketId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
