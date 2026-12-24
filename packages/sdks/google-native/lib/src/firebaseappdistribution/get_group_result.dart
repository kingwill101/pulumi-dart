// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGroup.
class const GetGroupResult({
  /// The display name of the group.
  final String? displayName,

  /// The number of invite links for this group.
  final int? inviteLinkCount,

  /// The name of the group resource. Format: `projects/{project_number}/groups/{group_alias}`
  final String? name,

  /// The number of releases this group is permitted to access.
  final int? releaseCount,

  /// The number of testers who are members of this group.
  final int? testerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'inviteLinkCount': ?inviteLinkCount,
      'name': ?name,
      'releaseCount': ?releaseCount,
      'testerCount': ?testerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      inviteLinkCount: pulumi.decodeOptional(
        map['inviteLinkCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      releaseCount: pulumi.decodeOptional(
        map['releaseCount'],
        pulumi.decodeInt,
      ),
      testerCount: pulumi.decodeOptional(map['testerCount'], pulumi.decodeInt),
    );
  }
}
