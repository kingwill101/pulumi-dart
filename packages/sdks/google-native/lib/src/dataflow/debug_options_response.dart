// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_sampling_config_response.dart';

/// Describes any options that have an effect on the debugging of pipelines.
class const DebugOptionsResponse({
  /// Configuration options for sampling elements from a running pipeline.
  required final pulumi.Input<DataSamplingConfigResponse> dataSampling,

  /// When true, enables the logging of the literal hot key to the user's Cloud Logging.
  required final pulumi.Input<bool> enableHotKeyLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSampling':
          pulumi.Input.mapInputValue<
            DataSamplingConfigResponse,
            Map<String, dynamic>
          >(dataSampling, (value) => value.toMap()),
      'enableHotKeyLogging': enableHotKeyLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSampling: pulumi.decodeObjectInput(
        map['dataSampling'],
        DataSamplingConfigResponse.fromMap,
      ),
      enableHotKeyLogging: pulumi.decodeInput(
        map['enableHotKeyLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
