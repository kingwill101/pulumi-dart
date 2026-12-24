// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of CanarySetting
class const CanarySettingResponse({
  /// The ID of the canary deployment.
  final pulumi.Input<String?>? deploymentId,

  /// The percent (0-100) of traffic diverted to a canary deployment.
  final pulumi.Input<int?>? percentTraffic,

  /// Stage variables overridden for a canary release deployment, including new stage variables introduced in the canary. These stage variables are represented as a string-to-string map between stage variable names and their values.
  final pulumi.Input<Map<String, String>?>? stageVariableOverrides,

  /// A Boolean flag to indicate whether the canary deployment uses the stage cache or not.
  final pulumi.Input<bool?>? useStageCache,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'percentTraffic': ?percentTraffic,
      'stageVariableOverrides': ?stageVariableOverrides,
      'useStageCache': ?useStageCache,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      percentTraffic: pulumi.decodeOptionalInput(
        map['percentTraffic'],
        pulumi.decodeInt,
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
