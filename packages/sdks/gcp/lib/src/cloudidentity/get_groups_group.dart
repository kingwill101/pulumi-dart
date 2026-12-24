// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_groups_group_additional_group_key.dart';
import 'get_groups_group_group_key.dart';

class const GetGroupsGroup({
  /// Additional group keys associated with the Group
  required final pulumi.Input<List<GetGroupsGroupAdditionalGroupKey>>
  additionalGroupKeys,

  /// The time when the Group was created.
  required final pulumi.Input<String> createTime,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// An extended description to help users determine the purpose of a Group.
  required final pulumi.Input<String> description,

  /// The display name of the Group.
  required final pulumi.Input<String> displayName,

  /// EntityKey of the Group.  Structure is documented below.
  required final pulumi.Input<List<GetGroupsGroupGroupKey>> groupKeys,

  /// The initial configuration options for creating a Group.
  ///
  /// See the
  /// [API reference](https://cloud.google.com/identity/docs/reference/rest/v1beta1/groups/create#initialgroupconfig)
  /// for possible values. Default value: "EMPTY" Possible values: ["INITIAL_GROUP_CONFIG_UNSPECIFIED", "WITH_INITIAL_OWNER", "EMPTY"]
  required final pulumi.Input<String> initialGroupConfig,

  /// The labels that apply to the Group.
  /// Contains 'cloudidentity.googleapis.com/groups.discussion_forum': '' if the Group is a Google Group or
  /// 'system/groups/external': '' if the Group is an external-identity-mapped group.
  required final pulumi.Input<Map<String, String>> labels,

  /// Resource name of the Group in the format: groups/{group_id}, where `groupId` is the unique ID assigned to the Group.
  required final pulumi.Input<String> name,

  /// The parent resource under which to list all Groups. Must be of the form identitysources/{identity_source_id} for external- identity-mapped groups or customers/{customer_id} for Google Groups.
  required final pulumi.Input<String> parent,

  /// The time when the Group was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalGroupKeys':
          pulumi.Input.mapInputValue<
            List<GetGroupsGroupAdditionalGroupKey>,
            List<Map<String, dynamic>>
          >(
            additionalGroupKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupsGroupAdditionalGroupKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': createTime,
      'deletionPolicy': deletionPolicy,
      'description': description,
      'displayName': displayName,
      'groupKeys':
          pulumi.Input.mapInputValue<
            List<GetGroupsGroupGroupKey>,
            List<Map<String, dynamic>>
          >(
            groupKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupsGroupGroupKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initialGroupConfig': initialGroupConfig,
      'labels': labels,
      'name': name,
      'parent': parent,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalGroupKeys: pulumi.decodeInput(
        map['additionalGroupKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupsGroupAdditionalGroupKey.fromMap,
        ),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      groupKeys: pulumi.decodeInput(
        map['groupKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetGroupsGroupGroupKey.fromMap),
      ),
      initialGroupConfig: pulumi.decodeInput(
        map['initialGroupConfig'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
