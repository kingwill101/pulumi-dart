// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_group_metadata_cloudidentity_v1beta1.dart';
import 'entity_key_cloudidentity_v1beta1.dart';
import 'posix_group.dart';

/// {@template pulumi_cloudidentity_v1beta1_group_cloudidentity_v1beta1_args_doc}
/// The set of arguments for Group.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1beta1_group_cloudidentity_v1beta1_args_doc}
class const GroupCloudidentityV1beta1Args({
  /// An extended description to help users determine the purpose of a `Group`. Must not be longer than 4,096 characters.
  final pulumi.Input<String?>? description,

  /// The display name of the `Group`.
  final pulumi.Input<String?>? displayName,

  /// Optional. Dynamic group metadata like queries and status.
  final pulumi.Input<DynamicGroupMetadataCloudidentityV1beta1?>?
  dynamicGroupMetadata,

  /// The `EntityKey` of the `Group`.
  required final pulumi.Input<EntityKeyCloudidentityV1beta1> groupKey,

  /// Required. The initial configuration option for the `Group`.
  required final pulumi.Input<String> initialGroupConfig,

  /// One or more label entries that apply to the Group. Currently supported labels contain a key with an empty value. Google Groups are the default type of group and have a label with a key of `cloudidentity.googleapis.com/groups.discussion_forum` and an empty value. Existing Google Groups can have an additional label with a key of `cloudidentity.googleapis.com/groups.security` and an empty value added to them. **This is an immutable change and the security label cannot be removed once added.** Dynamic groups have a label with a key of `cloudidentity.googleapis.com/groups.dynamic`. Identity-mapped groups for Cloud Search have a label with a key of `system/groups/external` and an empty value.
  required final pulumi.Input<Map<String, String>> labels,

  /// Immutable. The resource name of the entity under which this `Group` resides in the Cloud Identity resource hierarchy. Must be of the form `identitysources/{identity_source}` for external [identity-mapped groups](https://support.google.com/a/answer/9039510) or `customers/{customer_id}` for Google Groups. The `customer_id` must begin with "C" (for example, 'C046psxkn'). [Find your customer ID.] (https://support.google.com/cloudidentity/answer/10070793)
  required final pulumi.Input<String> parent,

  /// Optional. The POSIX groups associated with the `Group`.
  final pulumi.Input<List<PosixGroup>?>? posixGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'dynamicGroupMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            DynamicGroupMetadataCloudidentityV1beta1,
            Map<String, dynamic>
          >(dynamicGroupMetadata, (value) => value.toMap()),
      'groupKey':
          pulumi.Input.mapInputValue<
            EntityKeyCloudidentityV1beta1,
            Map<String, dynamic>
          >(groupKey, (value) => value.toMap()),
      'initialGroupConfig': initialGroupConfig,
      'labels': labels,
      'parent': parent,
      'posixGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<PosixGroup>,
            List<Map<String, dynamic>>
          >(
            posixGroups,
            (value) =>
                pulumi.Input.encodeList<PosixGroup, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      dynamicGroupMetadata: pulumi.decodeOptionalObjectInput(
        map['dynamicGroupMetadata'],
        DynamicGroupMetadataCloudidentityV1beta1.fromMap,
      ),
      groupKey: pulumi.decodeObjectInput(
        map['groupKey'],
        EntityKeyCloudidentityV1beta1.fromMap,
      ),
      initialGroupConfig: pulumi.decodeInput(
        map['initialGroupConfig'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      posixGroups: pulumi.decodeOptionalInput(
        map['posixGroups'],
        (value) => pulumi.decodeObjectList(value, PosixGroup.fromMap),
      ),
    );
  }
}
