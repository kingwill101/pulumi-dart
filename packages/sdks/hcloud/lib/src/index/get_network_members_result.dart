// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_members_member.dart';

/// Result data returned by getNetworkMembers.
class const GetNetworkMembersResult({
  final List<GetNetworkMembersMember>? members,

  /// ID the Network to list the members of.
  final int? networkId,

  /// Filter members by status. May be used multiple times.
  final List<String>? withStatuses,

  /// Filter members by subnet. May be used multiple times.
  final List<String>? withSubnets,

  /// Filter members by type. May be used multiple times.
  final List<String>? withTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'members': ?switch (members) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkMembersMember,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkId': ?networkId,
      'withStatuses': ?withStatuses,
      'withSubnets': ?withSubnets,
      'withTypes': ?withTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      members: pulumi.decodeOptional(
        map['members'],
        (value) =>
            pulumi.decodeObjectList(value, GetNetworkMembersMember.fromMap),
      ),
      networkId: pulumi.decodeOptional(map['networkId'], pulumi.decodeInt),
      withStatuses: pulumi.decodeOptional(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      withSubnets: pulumi.decodeOptional(
        map['withSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      withTypes: pulumi.decodeOptional(
        map['withTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
