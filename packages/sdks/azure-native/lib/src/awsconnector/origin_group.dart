// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_group_failover_criteria.dart';
import 'origin_group_members.dart';

/// Definition of OriginGroup
class const OriginGroup({
  /// A complex type that contains information about the failover criteria for an origin group. A complex data type that includes information about the failover criteria for an origin group, including the status codes for which CloudFront will failover from the primary origin to the second origin.
  final pulumi.Input<OriginGroupFailoverCriteria?>? failoverCriteria,

  /// The origin group's ID.
  final pulumi.Input<String?>? id,

  /// A complex type that contains information about the origins in an origin group. A complex data type for the origins included in an origin group.
  final pulumi.Input<OriginGroupMembers?>? members,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            OriginGroupFailoverCriteria,
            Map<String, dynamic>
          >(failoverCriteria, (value) => value.toMap()),
      'id': ?id,
      'members':
          ?pulumi.Input.mapOptionalInputValue<
            OriginGroupMembers,
            Map<String, dynamic>
          >(members, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverCriteria: pulumi.decodeOptionalObjectInput(
        map['failoverCriteria'],
        OriginGroupFailoverCriteria.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      members: pulumi.decodeOptionalObjectInput(
        map['members'],
        OriginGroupMembers.fromMap,
      ),
    );
  }
}
