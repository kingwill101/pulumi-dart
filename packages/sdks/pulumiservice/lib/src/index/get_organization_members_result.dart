// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_member_info.dart';

/// Result data returned by getOrganizationMembers.
class const GetOrganizationMembersResult({
  final List<OrganizationMemberInfo>? members,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'members': ?switch (members) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<OrganizationMemberInfo, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      members: pulumi.decodeOptional(
        map['members'],
        (value) =>
            pulumi.decodeObjectList(value, OrganizationMemberInfo.fromMap),
      ),
    );
  }
}
