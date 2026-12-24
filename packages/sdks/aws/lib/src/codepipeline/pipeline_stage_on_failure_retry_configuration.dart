// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineStageOnFailureRetryConfiguration({
  /// The method that you want to configure for automatic stage retry on stage failure. You can specify to retry only failed action in the stage or all actions in the stage. Possible values are `FAILED_ACTIONS` and `ALL_ACTIONS`.
  final pulumi.Input<String?>? retryMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retryMode': ?retryMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retryMode: pulumi.decodeOptionalInput(
        map['retryMode'],
        pulumi.decodeString,
      ),
    );
  }
}
