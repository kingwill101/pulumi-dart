// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsDestination({
  /// Reference ID for the destination.
  required final pulumi.Input<String> destinationRefId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinationRefId': destinationRefId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationRefId: pulumi.decodeInput(
        map['destinationRefId'],
        pulumi.decodeString,
      ),
    );
  }
}
