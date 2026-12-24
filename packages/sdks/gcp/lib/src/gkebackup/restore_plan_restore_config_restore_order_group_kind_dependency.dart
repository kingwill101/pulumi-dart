// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_plan_restore_config_restore_order_group_kind_dependency_requiring.dart';
import 'restore_plan_restore_config_restore_order_group_kind_dependency_satisfying.dart';

class const RestorePlanRestoreConfigRestoreOrderGroupKindDependency({
  /// The requiring group kind requires that the satisfying
  /// group kind be restored first.
  /// Structure is documented below.
  required final pulumi.Input<
    RestorePlanRestoreConfigRestoreOrderGroupKindDependencyRequiring
  >
  requiring,

  /// The satisfying group kind must be restored first
  /// in order to satisfy the dependency.
  /// Structure is documented below.
  required final pulumi.Input<
    RestorePlanRestoreConfigRestoreOrderGroupKindDependencySatisfying
  >
  satisfying,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requiring':
          pulumi.Input.mapInputValue<
            RestorePlanRestoreConfigRestoreOrderGroupKindDependencyRequiring,
            Map<String, dynamic>
          >(requiring, (value) => value.toMap()),
      'satisfying':
          pulumi.Input.mapInputValue<
            RestorePlanRestoreConfigRestoreOrderGroupKindDependencySatisfying,
            Map<String, dynamic>
          >(satisfying, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requiring: pulumi.decodeObjectInput(
        map['requiring'],
        RestorePlanRestoreConfigRestoreOrderGroupKindDependencyRequiring
            .fromMap,
      ),
      satisfying: pulumi.decodeObjectInput(
        map['satisfying'],
        RestorePlanRestoreConfigRestoreOrderGroupKindDependencySatisfying
            .fromMap,
      ),
    );
  }
}
