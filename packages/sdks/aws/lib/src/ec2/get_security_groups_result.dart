// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_groups_filter.dart';

/// Result data returned by getSecurityGroups.
class const GetSecurityGroupsResult({
  /// ARNs of the matched security groups.
  final List<String>? arns,
  final List<GetSecurityGroupsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// IDs of the matches security groups.
  final List<String>? ids,
  final String? region,
  final Map<String, String>? tags,

  /// VPC IDs of the matched security groups. The data source's tag or filter *will span VPCs* unless the `vpc-id` filter is also used.
  final List<String>? vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecurityGroupsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ids': ?ids,
      'region': ?region,
      'tags': ?tags,
      'vpcIds': ?vpcIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetSecurityGroupsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcIds: pulumi.decodeOptional(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
