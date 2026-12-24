// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_groups_result_policy.dart';

class const GetUserGroupsResult({
  /// Timestamp for the creation of the user group
  required final pulumi.Input<String> createdOn,

  /// Identifier of the user group.
  required final pulumi.Input<String> id,

  /// Last time the user group was modified.
  required final pulumi.Input<String> modifiedOn,

  /// Name of the user group.
  required final pulumi.Input<String> name,

  /// Policies attached to the User group
  required final pulumi.Input<List<GetUserGroupsResultPolicy>> policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'id': id,
      'modifiedOn': modifiedOn,
      'name': name,
      'policies':
          pulumi.Input.mapInputValue<
            List<GetUserGroupsResultPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserGroupsResultPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, GetUserGroupsResultPolicy.fromMap),
      ),
    );
  }
}
