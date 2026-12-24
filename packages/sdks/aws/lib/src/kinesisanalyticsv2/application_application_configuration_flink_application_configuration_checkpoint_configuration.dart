// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationFlinkApplicationConfigurationCheckpointConfiguration({
  /// Interval in milliseconds between checkpoint operations.
  final pulumi.Input<int?>? checkpointInterval,

  /// Whether checkpointing is enabled for a Flink-based application.
  final pulumi.Input<bool?>? checkpointingEnabled,

  /// Whether the application uses Kinesis Data Analytics' default checkpointing behavior. Valid values: `CUSTOM`, `DEFAULT`. Set this attribute to `CUSTOM` in order for any specified `checkpointingEnabled`, `checkpointInterval`, or `minPauseBetweenCheckpoints` attribute values to be effective. If this attribute is set to `DEFAULT`, the application will always use the following values: `checkpointingEnabled = true`, `checkpointInterval = 60000`, and `minPauseBetweenCheckpoints = 5000`.
  required final pulumi.Input<String> configurationType,

  /// Minimum time in milliseconds after a checkpoint operation completes that a new checkpoint operation can start.
  final pulumi.Input<int?>? minPauseBetweenCheckpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkpointInterval': ?checkpointInterval,
      'checkpointingEnabled': ?checkpointingEnabled,
      'configurationType': configurationType,
      'minPauseBetweenCheckpoints': ?minPauseBetweenCheckpoints,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkpointInterval: pulumi.decodeOptionalInput(
        map['checkpointInterval'],
        pulumi.decodeInt,
      ),
      checkpointingEnabled: pulumi.decodeOptionalInput(
        map['checkpointingEnabled'],
        pulumi.decodeBool,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      minPauseBetweenCheckpoints: pulumi.decodeOptionalInput(
        map['minPauseBetweenCheckpoints'],
        pulumi.decodeInt,
      ),
    );
  }
}
