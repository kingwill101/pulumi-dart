// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_deploy_parameter.dart';
import 'delivery_pipeline_serial_pipeline_stage_strategy.dart';

class const DeliveryPipelineSerialPipelineStage({
  /// Optional. The deploy parameters to use for the target in this stage.
  final pulumi.Input<List<DeliveryPipelineSerialPipelineStageDeployParameter>?>?
  deployParameters,

  /// Skaffold profiles to use when rendering the manifest for this stage's `Target`.
  final pulumi.Input<List<String>?>? profiles,

  /// Optional. The strategy to use for a `Rollout` to this stage.
  final pulumi.Input<DeliveryPipelineSerialPipelineStageStrategy?>? strategy,

  /// The targetId to which this stage points. This field refers exclusively to the last segment of a target name. For example, this field would just be `my-target` (rather than `projects/project/locations/location/targets/my-target`). The location of the `Target` is inferred to be the same as the location of the `DeliveryPipeline` that contains this `Stage`.
  final pulumi.Input<String?>? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeliveryPipelineSerialPipelineStageDeployParameter>,
            List<Map<String, dynamic>>
          >(
            deployParameters,
            (value) =>
                pulumi.Input.encodeList<
                  DeliveryPipelineSerialPipelineStageDeployParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profiles': ?profiles,
      'strategy':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategy,
            Map<String, dynamic>
          >(strategy, (value) => value.toMap()),
      'targetId': ?targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployParameters: pulumi.decodeOptionalInput(
        map['deployParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          DeliveryPipelineSerialPipelineStageDeployParameter.fromMap,
        ),
      ),
      profiles: pulumi.decodeOptionalInput(
        map['profiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      strategy: pulumi.decodeOptionalObjectInput(
        map['strategy'],
        DeliveryPipelineSerialPipelineStageStrategy.fromMap,
      ),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
    );
  }
}
