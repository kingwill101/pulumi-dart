// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobRemoteDebugConfig({
  /// Whether to enable remote debugging for the training job.
  final pulumi.Input<bool?>? enableRemoteDebug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableRemoteDebug': ?enableRemoteDebug};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableRemoteDebug: pulumi.decodeOptionalInput(
        map['enableRemoteDebug'],
        pulumi.decodeBool,
      ),
    );
  }
}
