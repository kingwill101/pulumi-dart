// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsFrameCaptureCdnSettingsFrameCaptureS3Settings({
  /// Canned ACL to apply to each S3 request.
  final pulumi.Input<String?>? cannedAcl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cannedAcl': ?cannedAcl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cannedAcl: pulumi.decodeOptionalInput(
        map['cannedAcl'],
        pulumi.decodeString,
      ),
    );
  }
}
