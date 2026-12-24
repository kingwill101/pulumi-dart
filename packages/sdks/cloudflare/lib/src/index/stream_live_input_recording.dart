// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamLiveInputRecording({
  /// Lists the origins allowed to display videos created with this input. Enter allowed origin domains in an array and use `*` for wildcard subdomains. An empty array allows videos to be viewed on any origin.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// Disables reporting the number of live viewers when this property is set to `true`.
  final pulumi.Input<bool?>? hideLiveViewerCount,

  /// Specifies the recording behavior for the live input. Set this value to `off` to prevent a recording. Set the value to `automatic` to begin a recording and transition to on-demand after Stream Live stops receiving input.
  /// Available values: "off", "automatic".
  final pulumi.Input<String?>? mode,

  /// Indicates if a video using the live input has the `requireSignedURLs` property set. Also enforces access controls on any video recording of the livestream with the live input.
  final pulumi.Input<bool?>? requireSignedUrls,

  /// Determines the amount of time a live input configured in `automatic` mode should wait before a recording transitions from live to on-demand. `0` is recommended for most use cases and indicates the platform default should be used.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOrigins': ?allowedOrigins,
      'hideLiveViewerCount': ?hideLiveViewerCount,
      'mode': ?mode,
      'requireSignedUrls': ?requireSignedUrls,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hideLiveViewerCount: pulumi.decodeOptionalInput(
        map['hideLiveViewerCount'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      requireSignedUrls: pulumi.decodeOptionalInput(
        map['requireSignedUrls'],
        pulumi.decodeBool,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
