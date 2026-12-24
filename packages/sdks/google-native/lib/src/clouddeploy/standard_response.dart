// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postdeploy_response.dart';
import 'predeploy_response.dart';

/// Standard represents the standard deployment strategy.
class const StandardResponse({
  /// Optional. Configuration for the postdeploy job. If this is not configured, postdeploy job will not be present.
  required final pulumi.Input<PostdeployResponse> postdeploy,

  /// Optional. Configuration for the predeploy job. If this is not configured, predeploy job will not be present.
  required final pulumi.Input<PredeployResponse> predeploy,

  /// Whether to verify a deployment.
  required final pulumi.Input<bool> verify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
