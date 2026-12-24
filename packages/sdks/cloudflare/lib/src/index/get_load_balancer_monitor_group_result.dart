// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_monitor_group_member.dart';

/// Result data returned by getLoadBalancerMonitorGroup.
class const GetLoadBalancerMonitorGroupResult({
  /// Identifier.
  final String? accountId,

  /// The timestamp of when the monitor group was created
  final String? createdOn,

  /// A short description of the monitor group
  final String? description,

  /// The ID of this resource.
  final String? id,

  /// List of monitors in this group
  final List<GetLoadBalancerMonitorGroupMember>? members,

  /// The timestamp of when the monitor group was last updated
  final String? modifiedOn,
  final String? monitorGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'description': ?description,
      'id': ?id,
      'members': ?switch (members) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerMonitorGroupMember,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'modifiedOn': ?modifiedOn,
      'monitorGroupId': ?monitorGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      members: pulumi.decodeOptional(
        map['members'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerMonitorGroupMember.fromMap,
        ),
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      monitorGroupId: pulumi.decodeOptional(
        map['monitorGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
