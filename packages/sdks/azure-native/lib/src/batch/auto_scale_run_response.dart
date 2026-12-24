// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_scale_run_error_response.dart';

/// The results and errors from an execution of a pool autoscale formula.
class const AutoScaleRunResponse({
  /// An error that occurred when autoscaling a pool.
  final pulumi.Input<AutoScaleRunErrorResponse?>? error,

  /// The time at which the autoscale formula was last evaluated.
  required final pulumi.Input<String> evaluationTime,

  /// Each variable value is returned in the form $variable=value, and variables are separated by semicolons.
  final pulumi.Input<String?>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            AutoScaleRunErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'evaluationTime': evaluationTime,
      'results': ?results,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        AutoScaleRunErrorResponse.fromMap,
      ),
      evaluationTime: pulumi.decodeInput(
        map['evaluationTime'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptionalInput(map['results'], pulumi.decodeString),
    );
  }
}
