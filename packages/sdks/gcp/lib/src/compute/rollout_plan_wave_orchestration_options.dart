// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rollout_plan_wave_orchestration_options_delay.dart';

class const RolloutPlanWaveOrchestrationOptions({
  /// Delays, if any, to be added between batches of projects.
  /// Structure is documented below.
  final pulumi.Input<List<RolloutPlanWaveOrchestrationOptionsDelay>?>? delays,

  /// Maximum number of locations to be orchestrated in parallel.
  final pulumi.Input<int?>? maxConcurrentLocations,

  /// Maximum number of resources to be orchestrated per location in parallel.
  final pulumi.Input<int?>? maxConcurrentResourcesPerLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delays':
          ?pulumi.Input.mapOptionalInputValue<
            List<RolloutPlanWaveOrchestrationOptionsDelay>,
            List<Map<String, dynamic>>
          >(
            delays,
            (value) =>
                pulumi.Input.encodeList<
                  RolloutPlanWaveOrchestrationOptionsDelay,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxConcurrentLocations': ?maxConcurrentLocations,
      'maxConcurrentResourcesPerLocation': ?maxConcurrentResourcesPerLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delays: pulumi.decodeOptionalInput(
        map['delays'],
        (value) => pulumi.decodeObjectList(
          value,
          RolloutPlanWaveOrchestrationOptionsDelay.fromMap,
        ),
      ),
      maxConcurrentLocations: pulumi.decodeOptionalInput(
        map['maxConcurrentLocations'],
        pulumi.decodeInt,
      ),
      maxConcurrentResourcesPerLocation: pulumi.decodeOptionalInput(
        map['maxConcurrentResourcesPerLocation'],
        pulumi.decodeInt,
      ),
    );
  }
}
