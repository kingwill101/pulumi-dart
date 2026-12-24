// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rolling_update_stateful_set_strategy_patch.dart';

/// StatefulSetUpdateStrategy indicates the strategy that the StatefulSet controller will use to perform updates. It includes any additional parameters necessary to perform the update for the indicated strategy.
class const StatefulSetUpdateStrategyPatch({
  /// RollingUpdate is used to communicate parameters when Type is RollingUpdateStatefulSetStrategyType.
  final pulumi.Input<RollingUpdateStatefulSetStrategyPatch?>? rollingUpdate,

  /// Type indicates the type of the StatefulSetUpdateStrategy. Default is RollingUpdate.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rollingUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            RollingUpdateStatefulSetStrategyPatch,
            Map<String, dynamic>
          >(rollingUpdate, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rollingUpdate: pulumi.decodeOptionalObjectInput(
        map['rollingUpdate'],
        RollingUpdateStatefulSetStrategyPatch.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
