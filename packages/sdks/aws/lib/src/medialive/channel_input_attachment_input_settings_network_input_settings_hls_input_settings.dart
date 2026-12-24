// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsNetworkInputSettingsHlsInputSettings({
  /// Bitrate, in bits per second, as in an HLS manifest.
  final pulumi.Input<int?>? bandwidth,

  /// Buffer segments.
  final pulumi.Input<int?>? bufferSegments,

  /// Number of consecutive times that attempts to read a manifest or segment must fail before the input is considered unavailable.
  final pulumi.Input<int?>? retries,

  /// Number of seconds between retries when an attempt to read a manifest or segment fails.
  final pulumi.Input<int?>? retryInterval,

  /// Source for the SCTE-35 messages that MediaLive ingests.
  final pulumi.Input<String?>? scte35Source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidth': ?bandwidth,
      'bufferSegments': ?bufferSegments,
      'retries': ?retries,
      'retryInterval': ?retryInterval,
      'scte35Source': ?scte35Source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidth: pulumi.decodeOptionalInput(map['bandwidth'], pulumi.decodeInt),
      bufferSegments: pulumi.decodeOptionalInput(
        map['bufferSegments'],
        pulumi.decodeInt,
      ),
      retries: pulumi.decodeOptionalInput(map['retries'], pulumi.decodeInt),
      retryInterval: pulumi.decodeOptionalInput(
        map['retryInterval'],
        pulumi.decodeInt,
      ),
      scte35Source: pulumi.decodeOptionalInput(
        map['scte35Source'],
        pulumi.decodeString,
      ),
    );
  }
}
