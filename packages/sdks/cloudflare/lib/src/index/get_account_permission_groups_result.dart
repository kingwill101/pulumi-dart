// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_permission_groups_result_meta.dart';

class const GetAccountPermissionGroupsResult({
  /// Identifier of the permission group.
  required final pulumi.Input<String> id,

  /// Attributes associated to the permission group.
  required final pulumi.Input<GetAccountPermissionGroupsResultMeta> meta,

  /// Name of the permission group.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'meta':
          pulumi.Input.mapInputValue<
            GetAccountPermissionGroupsResultMeta,
            Map<String, dynamic>
          >(meta, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      meta: pulumi.decodeObjectInput(
        map['meta'],
        GetAccountPermissionGroupsResultMeta.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
