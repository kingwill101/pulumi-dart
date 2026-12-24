// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_group_child_info_response.dart';
import 'management_group_details_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagementGroup.
class const GetManagementGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The list of children.
  final List<ManagementGroupChildInfoResponse>? children,

  /// The details of a management group.
  final ManagementGroupDetailsResponse? details,

  /// The friendly name of the management group.
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The AAD Tenant ID associated with the management group. For example, 00000000-0000-0000-0000-000000000000
  final String? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'children': ?switch (children) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagementGroupChildInfoResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'details': ?details?.toMap(),
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      children: pulumi.decodeOptional(
        map['children'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementGroupChildInfoResponse.fromMap,
        ),
      ),
      details: pulumi.decodeNullableObject(
        map['details'],
        ManagementGroupDetailsResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
