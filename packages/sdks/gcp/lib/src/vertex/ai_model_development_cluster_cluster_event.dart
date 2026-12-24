// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterClusterEvent({
  /// (Output)
  /// The detailed description of the cluster event.
  final pulumi.Input<String?>? eventMessage,

  /// (Output)
  /// The occurrence time of the cluster event.
  final pulumi.Input<String?>? eventTime,

  /// (Output)
  /// The type of the cluster event.
  /// Possible values:
  /// VM_PROLOG_ERROR
  /// VM_EPILOG_ERROR
  /// VM_CONTINUOUS_GPU_ERROR
  /// VM_SCAN_ERROR
  /// VM_SLURM_POWER_DOWN
  /// VM_SLURM_DRAIN
  /// VM_DELETION
  /// VM_REPORT_AND_REPLACEMENT
  /// VM_REBOOT
  final pulumi.Input<String?>? eventType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventMessage': ?eventMessage,
      'eventTime': ?eventTime,
      'eventType': ?eventType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventMessage: pulumi.decodeOptionalInput(
        map['eventMessage'],
        pulumi.decodeString,
      ),
      eventTime: pulumi.decodeOptionalInput(
        map['eventTime'],
        pulumi.decodeString,
      ),
      eventType: pulumi.decodeOptionalInput(
        map['eventType'],
        pulumi.decodeString,
      ),
    );
  }
}
