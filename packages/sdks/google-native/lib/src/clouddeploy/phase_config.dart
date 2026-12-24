// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postdeploy.dart';
import 'predeploy.dart';

/// PhaseConfig represents the configuration for a phase in the custom canary deployment.
class const PhaseConfig({
  /// Percentage deployment for the phase.
  required final pulumi.Input<int> percentage,

  /// The ID to assign to the `Rollout` phase. This value must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$`.
  required final pulumi.Input<String> phaseId,

  /// Optional. Configuration for the postdeploy job of this phase. If this is not configured, there will be no postdeploy job for this phase.
  final pulumi.Input<Postdeploy?>? postdeploy,

  /// Optional. Configuration for the predeploy job of this phase. If this is not configured, there will be no predeploy job for this phase.
  final pulumi.Input<Predeploy?>? predeploy,

  /// Skaffold profiles to use when rendering the manifest for this phase. These are in addition to the profiles list specified in the `DeliveryPipeline` stage.
  final pulumi.Input<List<String>?>? profiles,

  /// Whether to run verify tests after the deployment.
  final pulumi.Input<bool?>? verify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentage': percentage,
      'phaseId': phaseId,
      'postdeploy':
          ?pulumi.Input.mapOptionalInputValue<Postdeploy, Map<String, dynamic>>(
            postdeploy,
            (value) => value.toMap(),
          ),
      'predeploy':
          ?pulumi.Input.mapOptionalInputValue<Predeploy, Map<String, dynamic>>(
            predeploy,
            (value) => value.toMap(),
          ),
      'profiles': ?profiles,
      'verify': ?verify,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeInt),
      phaseId: pulumi.decodeInput(map['phaseId'], pulumi.decodeString),
      postdeploy: pulumi.decodeOptionalObjectInput(
        map['postdeploy'],
        Postdeploy.fromMap,
      ),
      predeploy: pulumi.decodeOptionalObjectInput(
        map['predeploy'],
        Predeploy.fromMap,
      ),
      profiles: pulumi.decodeOptionalInput(
        map['profiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verify: pulumi.decodeOptionalInput(map['verify'], pulumi.decodeBool),
    );
  }
}
