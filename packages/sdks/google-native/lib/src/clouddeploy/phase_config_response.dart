// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postdeploy_response.dart';
import 'predeploy_response.dart';

/// PhaseConfig represents the configuration for a phase in the custom canary deployment.
class const PhaseConfigResponse({
  /// Percentage deployment for the phase.
  required final pulumi.Input<int> percentage,

  /// The ID to assign to the `Rollout` phase. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$`.
  required final pulumi.Input<String> phaseId,

  /// Optional. Configuration for the postdeploy job of this phase. If this is not configured, there will be no postdeploy job for this phase.
  required final pulumi.Input<PostdeployResponse> postdeploy,

  /// Optional. Configuration for the predeploy job of this phase. If this is not configured, there will be no predeploy job for this phase.
  required final pulumi.Input<PredeployResponse> predeploy,

  /// Skaffold profiles to use when rendering the manifest for this phase. These are in addition to the profiles list specified in the `DeliveryPipeline` stage.
  required final pulumi.Input<List<String>> profiles,

  /// Whether to run verify tests after the deployment.
  required final pulumi.Input<bool> verify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentage': percentage,
      'phaseId': phaseId,
      'postdeploy':
          pulumi.Input.mapInputValue<PostdeployResponse, Map<String, dynamic>>(
            postdeploy,
            (value) => value.toMap(),
          ),
      'predeploy':
          pulumi.Input.mapInputValue<PredeployResponse, Map<String, dynamic>>(
            predeploy,
            (value) => value.toMap(),
          ),
      'profiles': profiles,
      'verify': verify,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeInt),
      phaseId: pulumi.decodeInput(map['phaseId'], pulumi.decodeString),
      postdeploy: pulumi.decodeObjectInput(
        map['postdeploy'],
        PostdeployResponse.fromMap,
      ),
      predeploy: pulumi.decodeObjectInput(
        map['predeploy'],
        PredeployResponse.fromMap,
      ),
      profiles: pulumi.decodeInput(
        map['profiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verify: pulumi.decodeInput(map['verify'], pulumi.decodeBool),
    );
  }
}
