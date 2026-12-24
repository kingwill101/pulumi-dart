// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_origin_group_failover_criteria.dart';
import 'distribution_origin_group_member.dart';

class const DistributionOriginGroup({
  /// The failover criteria for when to failover to the secondary origin.
  required final pulumi.Input<DistributionOriginGroupFailoverCriteria>
  failoverCriteria,

  /// Ordered member configuration blocks assigned to the origin group, where the first member is the primary origin. You must specify two members.
  required final pulumi.Input<List<DistributionOriginGroupMember>> members,
  required final pulumi.Input<String> originId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverCriteria':
          pulumi.Input.mapInputValue<
            DistributionOriginGroupFailoverCriteria,
            Map<String, dynamic>
          >(failoverCriteria, (value) => value.toMap()),
      'members':
          pulumi.Input.mapInputValue<
            List<DistributionOriginGroupMember>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionOriginGroupMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originId': originId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverCriteria: pulumi.decodeObjectInput(
        map['failoverCriteria'],
        DistributionOriginGroupFailoverCriteria.fromMap,
      ),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionOriginGroupMember.fromMap,
        ),
      ),
      originId: pulumi.decodeInput(map['originId'], pulumi.decodeString),
    );
  }
}
