// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StageCanarySettings({
  /// ID of the deployment that the canary points to.
  required final pulumi.Input<String> deploymentId,

  /// Percent `0.0` - `100.0` of traffic to divert to the canary deployment.
  final pulumi.Input<double?>? percentTraffic,

  /// Map of overridden stage `variables` (including new variables) for the canary deployment.
  final pulumi.Input<Map<String, String>?>? stageVariableOverrides,

  /// Whether the canary deployment uses the stage cache. Defaults to false.
  final pulumi.Input<bool?>? useStageCache,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': deploymentId,
      'percentTraffic': ?percentTraffic,
      'stageVariableOverrides': ?stageVariableOverrides,
      'useStageCache': ?useStageCache,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      percentTraffic: pulumi.decodeOptionalInput(
        map['percentTraffic'],
        pulumi.decodeNumber,
      ),
      stageVariableOverrides: pulumi.decodeOptionalInput(
        map['stageVariableOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      useStageCache: pulumi.decodeOptionalInput(
        map['useStageCache'],
        pulumi.decodeBool,
      ),
    );
  }
}
