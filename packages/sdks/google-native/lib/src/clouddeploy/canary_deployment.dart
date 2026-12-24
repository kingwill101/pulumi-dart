// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postdeploy.dart';
import 'predeploy.dart';

/// CanaryDeployment represents the canary deployment configuration
class const CanaryDeployment({
  /// The percentage based deployments that will occur as a part of a `Rollout`. List is expected in ascending order and each integer n is 0 &lt;= n &lt; 100.
  required final pulumi.Input<List<int>> percentages,

  /// Optional. Configuration for the postdeploy job of the last phase. If this is not configured, there will be no postdeploy job for this phase.
  final pulumi.Input<Postdeploy?>? postdeploy,

  /// Optional. Configuration for the predeploy job of the first phase. If this is not configured, there will be no predeploy job for this phase.
  final pulumi.Input<Predeploy?>? predeploy,

  /// Whether to run verify tests after each percentage deployment.
  final pulumi.Input<bool?>? verify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentages': percentages,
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
      'verify': ?verify,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentages: pulumi.decodeInput(
        map['percentages'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      postdeploy: pulumi.decodeOptionalObjectInput(
        map['postdeploy'],
        Postdeploy.fromMap,
      ),
      predeploy: pulumi.decodeOptionalObjectInput(
        map['predeploy'],
        Predeploy.fromMap,
      ),
      verify: pulumi.decodeOptionalInput(map['verify'], pulumi.decodeBool),
    );
  }
}
