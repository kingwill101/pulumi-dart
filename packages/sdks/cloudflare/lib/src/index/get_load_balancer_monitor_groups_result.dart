// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_monitor_groups_result_member.dart';

class const GetLoadBalancerMonitorGroupsResult({
  /// The timestamp of when the monitor group was created
  required final pulumi.Input<String> createdOn,

  /// A short description of the monitor group
  required final pulumi.Input<String> description,

  /// The ID of the Monitor Group to use for checking the health of origins within this pool.
  required final pulumi.Input<String> id,

  /// List of monitors in this group
  required final pulumi.Input<List<GetLoadBalancerMonitorGroupsResultMember>>
  members,

  /// The timestamp of when the monitor group was last updated
  required final pulumi.Input<String> modifiedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'description': description,
      'id': id,
      'members':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancerMonitorGroupsResultMember>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancerMonitorGroupsResultMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modifiedOn': modifiedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerMonitorGroupsResultMember.fromMap,
        ),
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
    );
  }
}
