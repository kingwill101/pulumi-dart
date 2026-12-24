// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_update_strategy_stage_group.dart';

class const FleetUpdateStrategyStage({
  /// Specifies the time in seconds to wait at the end of this stage before starting the next one.
  final pulumi.Input<int?>? afterStageWaitInSeconds,

  /// One or more `group` blocks as defined below.
  required final pulumi.Input<List<FleetUpdateStrategyStageGroup>> groups,

  /// The name which should be used for this stage.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterStageWaitInSeconds': ?afterStageWaitInSeconds,
      'groups':
          pulumi.Input.mapInputValue<
            List<FleetUpdateStrategyStageGroup>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<
                  FleetUpdateStrategyStageGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterStageWaitInSeconds: pulumi.decodeOptionalInput(
        map['afterStageWaitInSeconds'],
        pulumi.decodeInt,
      ),
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeObjectList(
          value,
          FleetUpdateStrategyStageGroup.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
