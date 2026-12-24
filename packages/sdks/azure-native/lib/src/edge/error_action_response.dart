// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Error Action Properties
class ErrorActionResponse {
  /// Max tolerated failures
  final pulumi.Input<int?>? maxToleratedFailures;

  /// Error action mode
  final pulumi.Input<String?>? mode;

  /// Creates a new [ErrorActionResponse].
  /// [maxToleratedFailures] Max tolerated failures
  /// [mode] Error action mode
  new({this.maxToleratedFailures, pulumi.Input<String?>? mode})
    : mode = mode ?? pulumi.Input.fromValue('stopOnAnyFailure');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxToleratedFailures': ?maxToleratedFailures,
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxToleratedFailures: pulumi.decodeOptionalInput(
        map['maxToleratedFailures'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
