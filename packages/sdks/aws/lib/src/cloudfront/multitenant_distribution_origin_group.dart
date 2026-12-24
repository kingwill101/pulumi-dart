// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_origin_group_failover_criteria.dart';
import 'multitenant_distribution_origin_group_member.dart';

class const MultitenantDistributionOriginGroup({
  /// Failover criteria for when to failover to the secondary origin. See Failover Criteria below.
  required final pulumi.Input<
    MultitenantDistributionOriginGroupFailoverCriteria
  >
  failoverCriteria,

  /// Identifier for the distribution.
  required final pulumi.Input<String> id,

  /// List of origins in this origin group. Must contain exactly 2 members. See Origin Group Member below.
  required final pulumi.Input<List<MultitenantDistributionOriginGroupMember>>
  members,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverCriteria':
          pulumi.Input.mapInputValue<
            MultitenantDistributionOriginGroupFailoverCriteria,
            Map<String, dynamic>
          >(failoverCriteria, (value) => value.toMap()),
      'id': id,
      'members':
          pulumi.Input.mapInputValue<
            List<MultitenantDistributionOriginGroupMember>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionOriginGroupMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverCriteria: pulumi.decodeObjectInput(
        map['failoverCriteria'],
        MultitenantDistributionOriginGroupFailoverCriteria.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionOriginGroupMember.fromMap,
        ),
      ),
    );
  }
}
