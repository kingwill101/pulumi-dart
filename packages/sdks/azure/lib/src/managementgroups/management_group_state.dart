// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ManagementGroup resources.
class const ManagementGroupState({
  /// A friendly name for this Management Group. If not specified, this will be the same as the `name`.
  final pulumi.Input<String?>? displayName,

  /// The name or UUID for this Management Group, which needs to be unique across your tenant. A new UUID will be generated if not provided. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Parent Management Group.
  final pulumi.Input<String?>? parentManagementGroupId,

  /// A list of Subscription GUIDs which should be assigned to the Management Group.
  ///
  /// &gt; **Note:** To clear all Subscriptions from the Management Group set `subscriptionIds` to an empty list
  final pulumi.Input<List<String>?>? subscriptionIds,

  /// The Management Group ID with the Tenant ID prefix.
  final pulumi.Input<String?>? tenantScopedId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'name': ?name,
      'parentManagementGroupId': ?parentManagementGroupId,
      'subscriptionIds': ?subscriptionIds,
      'tenantScopedId': ?tenantScopedId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentManagementGroupId: pulumi.decodeOptionalInput(
        map['parentManagementGroupId'],
        pulumi.decodeString,
      ),
      subscriptionIds: pulumi.decodeOptionalInput(
        map['subscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tenantScopedId: pulumi.decodeOptionalInput(
        map['tenantScopedId'],
        pulumi.decodeString,
      ),
    );
  }
}
