// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postdeploy.dart';
import 'predeploy.dart';

/// Standard represents the standard deployment strategy.
class const Standard({
  /// Optional. Configuration for the postdeploy job. If this is not configured, postdeploy job will not be present.
  final pulumi.Input<Postdeploy?>? postdeploy,

  /// Optional. Configuration for the predeploy job. If this is not configured, predeploy job will not be present.
  final pulumi.Input<Predeploy?>? predeploy,

  /// Whether to verify a deployment.
  final pulumi.Input<bool?>? verify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
