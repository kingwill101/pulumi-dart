// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_plan_restore_config_restore_order_group_kind_dependency.dart';

class const RestorePlanRestoreConfigRestoreOrder({
  /// A list of group kind dependency pairs
  /// that is used by Backup for GKE to
  /// generate a group kind restore order.
  /// Structure is documented below.
  required final pulumi.Input<
    List<RestorePlanRestoreConfigRestoreOrderGroupKindDependency>
  >
  groupKindDependencies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupKindDependencies':
          pulumi.Input.mapInputValue<
            List<RestorePlanRestoreConfigRestoreOrderGroupKindDependency>,
            List<Map<String, dynamic>>
          >(
            groupKindDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  RestorePlanRestoreConfigRestoreOrderGroupKindDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupKindDependencies: pulumi.decodeInput(
        map['groupKindDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          RestorePlanRestoreConfigRestoreOrderGroupKindDependency.fromMap,
        ),
      ),
    );
  }
}
