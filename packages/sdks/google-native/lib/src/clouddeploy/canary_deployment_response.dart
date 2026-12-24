// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postdeploy_response.dart';
import 'predeploy_response.dart';

/// CanaryDeployment represents the canary deployment configuration
class const CanaryDeploymentResponse({
  /// The percentage based deployments that will occur as a part of a `Rollout`. List is expected in ascending order and each integer n is 0 &lt;= n &lt; 100.
  required final pulumi.Input<List<int>> percentages,

  /// Optional. Configuration for the postdeploy job of the last phase. If this is not configured, there will be no postdeploy job for this phase.
  required final pulumi.Input<PostdeployResponse> postdeploy,

  /// Optional. Configuration for the predeploy job of the first phase. If this is not configured, there will be no predeploy job for this phase.
  required final pulumi.Input<PredeployResponse> predeploy,

  /// Whether to run verify tests after each percentage deployment.
  required final pulumi.Input<bool> verify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentages': percentages,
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
      'verify': verify,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentages: pulumi.decodeInput(
        map['percentages'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      postdeploy: pulumi.decodeObjectInput(
        map['postdeploy'],
        PostdeployResponse.fromMap,
      ),
      predeploy: pulumi.decodeObjectInput(
        map['predeploy'],
        PredeployResponse.fromMap,
      ),
      verify: pulumi.decodeInput(map['verify'], pulumi.decodeBool),
    );
  }
}
