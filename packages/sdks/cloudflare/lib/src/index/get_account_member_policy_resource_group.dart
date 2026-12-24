// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_member_policy_resource_group_meta.dart';
import 'get_account_member_policy_resource_group_scope.dart';

class const GetAccountMemberPolicyResourceGroup({
  /// Identifier of the resource group.
  required final pulumi.Input<String> id,

  /// Attributes associated to the resource group.
  required final pulumi.Input<GetAccountMemberPolicyResourceGroupMeta> meta,

  /// Name of the resource group.
  required final pulumi.Input<String> name,

  /// The scope associated to the resource group
  required final pulumi.Input<List<GetAccountMemberPolicyResourceGroupScope>>
  scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'meta':
          pulumi.Input.mapInputValue<
            GetAccountMemberPolicyResourceGroupMeta,
            Map<String, dynamic>
          >(meta, (value) => value.toMap()),
      'name': name,
      'scopes':
          pulumi.Input.mapInputValue<
            List<GetAccountMemberPolicyResourceGroupScope>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountMemberPolicyResourceGroupScope,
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
        GetAccountMemberPolicyResourceGroupMeta.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountMemberPolicyResourceGroupScope.fromMap,
        ),
      ),
    );
  }
}
