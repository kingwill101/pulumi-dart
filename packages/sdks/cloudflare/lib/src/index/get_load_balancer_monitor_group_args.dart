// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_load_balancer_monitor_group_get_load_balancer_monitor_group_args_doc}
/// Arguments for getLoadBalancerMonitorGroup.
/// {@endtemplate}
/// {@macro pulumi_index_get_load_balancer_monitor_group_get_load_balancer_monitor_group_args_doc}
class const GetLoadBalancerMonitorGroupArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> monitorGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'monitorGroupId': monitorGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      monitorGroupId: pulumi.decodeInput(
        map['monitorGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
