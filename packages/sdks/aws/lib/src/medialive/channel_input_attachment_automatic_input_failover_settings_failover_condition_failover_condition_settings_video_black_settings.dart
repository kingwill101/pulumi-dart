// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsVideoBlackSettings({
  /// Threshold below which MediaLive considers a pixel to be black, expressed as a decimal fraction of white. For example, `0.1` means 10% white (90% black). For the input to be considered black, every pixel in a frame must be below this threshold. The range is 0.0 to 1.0, with any number of decimal places.
  final pulumi.Input<double?>? blackDetectThreshold,

  /// Amount of time, in milliseconds, that the active input must be black before automatic input failover occurs.
  final pulumi.Input<int?>? videoBlackThresholdMsec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blackDetectThreshold': ?blackDetectThreshold,
      'videoBlackThresholdMsec': ?videoBlackThresholdMsec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blackDetectThreshold: pulumi.decodeOptionalInput(
        map['blackDetectThreshold'],
        pulumi.decodeNumber,
      ),
      videoBlackThresholdMsec: pulumi.decodeOptionalInput(
        map['videoBlackThresholdMsec'],
        pulumi.decodeInt,
      ),
    );
  }
}
