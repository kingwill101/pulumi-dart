// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_parent_group_info_response.dart';

/// The entity.
class const EntityInfoResponse({
  /// The friendly name of the management group.
  final pulumi.Input<String?>? displayName,

  /// The fully qualified ID for the entity.  For example, /providers/Microsoft.Management/managementGroups/0000000-0000-0000-0000-000000000000
  required final pulumi.Input<String> id,

  /// The users specific permissions to this item.
  final pulumi.Input<String?>? inheritedPermissions,

  /// The name of the entity. For example, 00000000-0000-0000-0000-000000000000
  required final pulumi.Input<String> name,

  /// Number of children is the number of Groups that are exactly one level underneath the current Group.
  final pulumi.Input<int?>? numberOfChildGroups,

  /// Number of children is the number of Groups and Subscriptions that are exactly one level underneath the current Group.
  final pulumi.Input<int?>? numberOfChildren,

  /// Number of Descendants
  final pulumi.Input<int?>? numberOfDescendants,

  /// (Optional) The ID of the parent management group.
  final pulumi.Input<EntityParentGroupInfoResponse?>? parent,

  /// The parent display name chain from the root group to the immediate parent
  final pulumi.Input<List<String>?>? parentDisplayNameChain,

  /// The parent name chain from the root group to the immediate parent
  final pulumi.Input<List<String>?>? parentNameChain,

  /// The users specific permissions to this item.
  final pulumi.Input<String?>? permissions,

  /// The AAD Tenant ID associated with the entity. For example, 00000000-0000-0000-0000-000000000000
  final pulumi.Input<String?>? tenantId,

  /// The type of the resource. For example, Microsoft.Management/managementGroups
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': id,
      'inheritedPermissions': ?inheritedPermissions,
      'name': name,
      'numberOfChildGroups': ?numberOfChildGroups,
      'numberOfChildren': ?numberOfChildren,
      'numberOfDescendants': ?numberOfDescendants,
      'parent':
          ?pulumi.Input.mapOptionalInputValue<
            EntityParentGroupInfoResponse,
            Map<String, dynamic>
          >(parent, (value) => value.toMap()),
      'parentDisplayNameChain': ?parentDisplayNameChain,
      'parentNameChain': ?parentNameChain,
      'permissions': ?permissions,
      'tenantId': ?tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      inheritedPermissions: pulumi.decodeOptionalInput(
        map['inheritedPermissions'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      numberOfChildGroups: pulumi.decodeOptionalInput(
        map['numberOfChildGroups'],
        pulumi.decodeInt,
      ),
      numberOfChildren: pulumi.decodeOptionalInput(
        map['numberOfChildren'],
        pulumi.decodeInt,
      ),
      numberOfDescendants: pulumi.decodeOptionalInput(
        map['numberOfDescendants'],
        pulumi.decodeInt,
      ),
      parent: pulumi.decodeOptionalObjectInput(
        map['parent'],
        EntityParentGroupInfoResponse.fromMap,
      ),
      parentDisplayNameChain: pulumi.decodeOptionalInput(
        map['parentDisplayNameChain'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parentNameChain: pulumi.decodeOptionalInput(
        map['parentNameChain'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
