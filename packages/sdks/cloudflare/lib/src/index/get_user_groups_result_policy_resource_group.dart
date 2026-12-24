// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_groups_result_policy_resource_group_meta.dart';
import 'get_user_groups_result_policy_resource_group_scope.dart';

class const GetUserGroupsResultPolicyResourceGroup({
  /// Identifier of the resource group.
  required final pulumi.Input<String> id,

  /// Attributes associated to the resource group.
  required final pulumi.Input<GetUserGroupsResultPolicyResourceGroupMeta> meta,

  /// Name of the resource group.
  required final pulumi.Input<String> name,

  /// The scope associated to the resource group
  required final pulumi.Input<List<GetUserGroupsResultPolicyResourceGroupScope>>
  scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'meta':
          pulumi.Input.mapInputValue<
            GetUserGroupsResultPolicyResourceGroupMeta,
            Map<String, dynamic>
          >(meta, (value) => value.toMap()),
      'name': name,
      'scopes':
          pulumi.Input.mapInputValue<
            List<GetUserGroupsResultPolicyResourceGroupScope>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserGroupsResultPolicyResourceGroupScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      meta: pulumi.decodeObjectInput(
        map['meta'],
        GetUserGroupsResultPolicyResourceGroupMeta.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserGroupsResultPolicyResourceGroupScope.fromMap,
        ),
      ),
    );
  }
}
