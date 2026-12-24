// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_group_metadata_response_cloudidentity_v1beta1.dart';
import 'entity_key_response_cloudidentity_v1beta1.dart';
import 'posix_group_response.dart';

/// Result data returned by getGroup.
class const GetGroupCloudidentityV1beta1Result({
  /// Additional group keys associated with the Group.
  final List<EntityKeyResponseCloudidentityV1beta1>? additionalGroupKeys,

  /// The time when the `Group` was created.
  final String? createTime,

  /// An extended description to help users determine the purpose of a `Group`. Must not be longer than 4,096 characters.
  final String? description,

  /// The display name of the `Group`.
  final String? displayName,

  /// Optional. Dynamic group metadata like queries and status.
  final DynamicGroupMetadataResponseCloudidentityV1beta1? dynamicGroupMetadata,

  /// The `EntityKey` of the `Group`.
  final EntityKeyResponseCloudidentityV1beta1? groupKey,

  /// One or more label entries that apply to the Group. Currently supported labels contain a key with an empty value. Google Groups are the default type of group and have a label with a key of `cloudidentity.googleapis.com/groups.discussion_forum` and an empty value. Existing Google Groups can have an additional label with a key of `cloudidentity.googleapis.com/groups.security` and an empty value added to them. **This is an immutable change and the security label cannot be removed once added.** Dynamic groups have a label with a key of `cloudidentity.googleapis.com/groups.dynamic`. Identity-mapped groups for Cloud Search have a label with a key of `system/groups/external` and an empty value.
  final Map<String, String>? labels,

  /// The [resource name](https://cloud.google.com/apis/design/resource_names) of the `Group`. Shall be of the form `groups/{group_id}`.
  final String? name,

  /// Immutable. The resource name of the entity under which this `Group` resides in the Cloud Identity resource hierarchy. Must be of the form `identitysources/{identity_source}` for external [identity-mapped groups](https://support.google.com/a/answer/9039510) or `customers/{customer_id}` for Google Groups. The `customer_id` must begin with "C" (for example, 'C046psxkn'). [Find your customer ID.] (https://support.google.com/cloudidentity/answer/10070793)
  final String? parent,

  /// Optional. The POSIX groups associated with the `Group`.
  final List<PosixGroupResponse>? posixGroups,

  /// The time when the `Group` was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalGroupKeys': ?switch (additionalGroupKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EntityKeyResponseCloudidentityV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'dynamicGroupMetadata': ?dynamicGroupMetadata?.toMap(),
      'groupKey': ?groupKey?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'parent': ?parent,
      'posixGroups': ?switch (posixGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PosixGroupResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalGroupKeys: pulumi.decodeOptional(
        map['additionalGroupKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          EntityKeyResponseCloudidentityV1beta1.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      dynamicGroupMetadata: pulumi.decodeNullableObject(
        map['dynamicGroupMetadata'],
        DynamicGroupMetadataResponseCloudidentityV1beta1.fromMap,
      ),
      groupKey: pulumi.decodeNullableObject(
        map['groupKey'],
        EntityKeyResponseCloudidentityV1beta1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      posixGroups: pulumi.decodeOptional(
        map['posixGroups'],
        (value) => pulumi.decodeObjectList(value, PosixGroupResponse.fromMap),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
