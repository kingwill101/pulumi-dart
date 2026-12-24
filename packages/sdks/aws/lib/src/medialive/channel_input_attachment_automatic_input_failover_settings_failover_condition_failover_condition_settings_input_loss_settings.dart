// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsInputLossSettings({
  /// Amount of time, in milliseconds, that no input is detected before an input failover occurs.
  final pulumi.Input<int?>? inputLossThresholdMsec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inputLossThresholdMsec': ?inputLossThresholdMsec};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputLossThresholdMsec: pulumi.decodeOptionalInput(
        map['inputLossThresholdMsec'],
        pulumi.decodeInt,
      ),
    );
  }
}
