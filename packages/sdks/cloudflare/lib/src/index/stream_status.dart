// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamStatus({
  /// Specifies why the video failed to encode. This field is empty if the video is not in an `error` state. Preferred for programmatic use.
  final pulumi.Input<String?>? errorReasonCode,

  /// Specifies why the video failed to encode using a human readable error message in English. This field is empty if the video is not in an `error` state.
  final pulumi.Input<String?>? errorReasonText,

  /// Indicates the size of the entire upload in bytes. The value must be a non-negative integer.
  final pulumi.Input<String?>? pctComplete,

  /// Specifies the processing status for all quality levels for a video.
  /// Available values: "pendingupload", "downloading", "queued", "inprogress", "ready", "error", "live-inprogress".
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorReasonCode': ?errorReasonCode,
      'errorReasonText': ?errorReasonText,
      'pctComplete': ?pctComplete,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorReasonCode: pulumi.decodeOptionalInput(
        map['errorReasonCode'],
        pulumi.decodeString,
      ),
      errorReasonText: pulumi.decodeOptionalInput(
        map['errorReasonText'],
        pulumi.decodeString,
      ),
      pctComplete: pulumi.decodeOptionalInput(
        map['pctComplete'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
