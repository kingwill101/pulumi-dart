// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_groups_group.dart';

/// Result data returned by getGroups.
class const GetGroupsResult({
  final String? displayNamePrefix,

  /// The display names of the groups.
  final List<String>? displayNames,

  /// A list of groups. Each `group` object provides the attributes documented below.
  final List<GetGroupsGroup>? groups,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? ignoreMissing,

  /// Whether the group is mail-enabled.
  final bool? mailEnabled,

  /// The object IDs of the groups.
  final List<String>? objectIds,
  final bool? returnAll,

  /// Whether the group is security-enabled.
  final bool? securityEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayNamePrefix': ?displayNamePrefix,
      'displayNames': ?displayNames,
      'groups': ?switch (groups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupsGroup, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ignoreMissing': ?ignoreMissing,
      'mailEnabled': ?mailEnabled,
      'objectIds': ?objectIds,
      'returnAll': ?returnAll,
      'securityEnabled': ?securityEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayNamePrefix: pulumi.decodeOptional(
        map['displayNamePrefix'],
        pulumi.decodeString,
      ),
      displayNames: pulumi.decodeOptional(
        map['displayNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groups: pulumi.decodeOptional(
        map['groups'],
        (value) => pulumi.decodeObjectList(value, GetGroupsGroup.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ignoreMissing: pulumi.decodeOptional(
        map['ignoreMissing'],
        pulumi.decodeBool,
      ),
      mailEnabled: pulumi.decodeOptional(map['mailEnabled'], pulumi.decodeBool),
      objectIds: pulumi.decodeOptional(
        map['objectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      returnAll: pulumi.decodeOptional(map['returnAll'], pulumi.decodeBool),
      securityEnabled: pulumi.decodeOptional(
        map['securityEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
