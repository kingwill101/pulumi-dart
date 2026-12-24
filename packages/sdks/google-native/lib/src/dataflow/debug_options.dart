// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_sampling_config.dart';

/// Describes any options that have an effect on the debugging of pipelines.
class const DebugOptions({
  /// Configuration options for sampling elements from a running pipeline.
  final pulumi.Input<DataSamplingConfig?>? dataSampling,

  /// When true, enables the logging of the literal hot key to the user's Cloud Logging.
  final pulumi.Input<bool?>? enableHotKeyLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSampling':
          ?pulumi.Input.mapOptionalInputValue<
            DataSamplingConfig,
            Map<String, dynamic>
          >(dataSampling, (value) => value.toMap()),
      'enableHotKeyLogging': ?enableHotKeyLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSampling: pulumi.decodeOptionalObjectInput(
        map['dataSampling'],
        DataSamplingConfig.fromMap,
      ),
      enableHotKeyLogging: pulumi.decodeOptionalInput(
        map['enableHotKeyLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
