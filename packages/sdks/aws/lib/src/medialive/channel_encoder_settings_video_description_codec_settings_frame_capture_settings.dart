// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsVideoDescriptionCodecSettingsFrameCaptureSettings({
  /// Frequency at which to capture frames for inclusion in the output.
  final pulumi.Input<int?>? captureInterval,

  /// Unit for the frame capture interval.
  final pulumi.Input<String?>? captureIntervalUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'captureInterval': ?captureInterval,
      'captureIntervalUnits': ?captureIntervalUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captureInterval: pulumi.decodeOptionalInput(
        map['captureInterval'],
        pulumi.decodeInt,
      ),
      captureIntervalUnits: pulumi.decodeOptionalInput(
        map['captureIntervalUnits'],
        pulumi.decodeString,
      ),
    );
  }
}
