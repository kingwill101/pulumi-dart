// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deploy_parameters_response.dart';
import 'strategy_response.dart';

/// Stage specifies a location to which to deploy.
class const StageResponse({
  /// Optional. The deploy parameters to use for the target in this stage.
  required final pulumi.Input<List<DeployParametersResponse>> deployParameters,

  /// Skaffold profiles to use when rendering the manifest for this stage's `Target`.
  required final pulumi.Input<List<String>> profiles,

  /// Optional. The strategy to use for a `Rollout` to this stage.
  required final pulumi.Input<StrategyResponse> strategy,

  /// The target_id to which this stage points. This field refers exclusively to the last segment of a target name. For example, this field would just be `my-target` (rather than `projects/project/locations/location/targets/my-target`). The location of the `Target` is inferred to be the same as the location of the `DeliveryPipeline` that contains this `Stage`.
  required final pulumi.Input<String> targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployParameters':
          pulumi.Input.mapInputValue<
            List<DeployParametersResponse>,
            List<Map<String, dynamic>>
          >(
            deployParameters,
            (value) =>
                pulumi.Input.encodeList<
                  DeployParametersResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profiles': profiles,
      'strategy':
          pulumi.Input.mapInputValue<StrategyResponse, Map<String, dynamic>>(
            strategy,
            (value) => value.toMap(),
          ),
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployParameters: pulumi.decodeInput(
        map['deployParameters'],
        (value) =>
            pulumi.decodeObjectList(value, DeployParametersResponse.fromMap),
      ),
      profiles: pulumi.decodeInput(
        map['profiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      strategy: pulumi.decodeObjectInput(
        map['strategy'],
        StrategyResponse.fromMap,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
