// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'descendant_parent_group_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagementGroupSubscription.
class const GetManagementGroupSubscriptionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The friendly name of the subscription.
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The ID of the parent management group.
  final DescendantParentGroupInfoResponse? parent,

  /// The state of the subscription.
  final String? state,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The AAD Tenant ID associated with the subscription. For example, 00000000-0000-0000-0000-000000000000
  final String? tenant,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'parent': ?parent?.toMap(),
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'tenant': ?tenant,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeNullableObject(
        map['parent'],
        DescendantParentGroupInfoResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenant: pulumi.decodeOptional(map['tenant'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
