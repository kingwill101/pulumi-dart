// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagementGroup.
class const GetManagementGroupResult({
  /// A list of Management Group IDs which directly or indirectly belong to this Management Group.
  final List<String>? allManagementGroupIds,

  /// A list of Subscription IDs which are assigned to this Management Group or its children Management Groups.
  final List<String>? allSubscriptionIds,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of Management Group IDs which directly belong to this Management Group.
  final List<String>? managementGroupIds,
  final String? name,

  /// The ID of any Parent Management Group.
  final String? parentManagementGroupId,

  /// A list of Subscription IDs which are directly assigned to this Management Group.
  final List<String>? subscriptionIds,

  /// The Management Group ID with the Tenant ID prefix.
  final String? tenantScopedId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allManagementGroupIds': ?allManagementGroupIds,
      'allSubscriptionIds': ?allSubscriptionIds,
      'displayName': ?displayName,
      'id': ?id,
      'managementGroupIds': ?managementGroupIds,
      'name': ?name,
      'parentManagementGroupId': ?parentManagementGroupId,
      'subscriptionIds': ?subscriptionIds,
      'tenantScopedId': ?tenantScopedId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allManagementGroupIds: pulumi.decodeOptional(
        map['allManagementGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allSubscriptionIds: pulumi.decodeOptional(
        map['allSubscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managementGroupIds: pulumi.decodeOptional(
        map['managementGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentManagementGroupId: pulumi.decodeOptional(
        map['parentManagementGroupId'],
        pulumi.decodeString,
      ),
      subscriptionIds: pulumi.decodeOptional(
        map['subscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tenantScopedId: pulumi.decodeOptional(
        map['tenantScopedId'],
        pulumi.decodeString,
      ),
    );
  }
}
