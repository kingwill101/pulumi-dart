// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rbac_stack_scope.dart';
import 'tag_condition.dart';

class const RoleStackRule({
  /// Apply to every entity of this type in the organization. Exactly one of `all`, `id`, or `tags` must be set.
  final pulumi.Input<bool?>? all,

  /// Apply to a single entity: a stack's `stackId` (from `getStack`), an environment's `environmentId`, or a cloud account's `insightsAccountId`.
  final pulumi.Input<String?>? id,

  /// Stack scopes to grant on the selected stacks.
  final pulumi.Input<List<RbacStackScope>?>? scopes,

  /// Apply to entities whose tags match every condition.
  final pulumi.Input<List<TagCondition>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all': ?all,
      'id': ?id,
      'scopes':
          ?pulumi
              .Input.mapOptionalInputValue<List<RbacStackScope>, List<String>>(
            scopes,
            (value) => pulumi.Input.encodeList<RbacStackScope, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagCondition>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(map['all'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeEnumList(value, RbacStackScope.fromValue),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagCondition.fromMap),
      ),
    );
  }
}
