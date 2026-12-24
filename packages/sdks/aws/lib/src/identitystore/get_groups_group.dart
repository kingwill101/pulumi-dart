// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_groups_group_external_id.dart';

class const GetGroupsGroup({
  /// Description of the specified group.
  required final pulumi.Input<String> description,

  /// Group's display name.
  required final pulumi.Input<String> displayName,

  /// List of identifiers issued to this resource by an external identity provider.
  required final pulumi.Input<List<GetGroupsGroupExternalId>> externalIds,

  /// Identifier of the group in the Identity Store.
  required final pulumi.Input<String> groupId,

  /// Identity Store ID associated with the Single Sign-On (SSO) Instance.
  required final pulumi.Input<String> identityStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'externalIds':
          pulumi.Input.mapInputValue<
            List<GetGroupsGroupExternalId>,
            List<Map<String, dynamic>>
          >(
            externalIds,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupsGroupExternalId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupId': groupId,
      'identityStoreId': identityStoreId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      externalIds: pulumi.decodeInput(
        map['externalIds'],
        (value) =>
            pulumi.decodeObjectList(value, GetGroupsGroupExternalId.fromMap),
      ),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      identityStoreId: pulumi.decodeInput(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
