// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_monitor_group_member.dart';

/// {@template pulumi_index_load_balancer_monitor_group_load_balancer_monitor_group_args_doc}
/// The set of arguments for LoadBalancerMonitorGroup.
/// {@endtemplate}
/// {@macro pulumi_index_load_balancer_monitor_group_load_balancer_monitor_group_args_doc}
class const LoadBalancerMonitorGroupArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// A short description of the monitor group
  required final pulumi.Input<String> description,

  /// List of monitors in this group
  required final pulumi.Input<List<LoadBalancerMonitorGroupMember>> members,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': description,
      'members':
          pulumi.Input.mapInputValue<
            List<LoadBalancerMonitorGroupMember>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerMonitorGroupMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerMonitorGroupMember.fromMap,
        ),
      ),
    );
  }
}
