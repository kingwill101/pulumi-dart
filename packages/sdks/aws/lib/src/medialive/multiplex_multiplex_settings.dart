// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultiplexMultiplexSettings({
  /// Maximum video buffer delay.
  final pulumi.Input<int?>? maximumVideoBufferDelayMilliseconds,

  /// Transport stream bit rate.
  required final pulumi.Input<int> transportStreamBitrate,

  /// Unique ID for each multiplex.
  required final pulumi.Input<int> transportStreamId,

  /// Transport stream reserved bit rate.
  final pulumi.Input<int?>? transportStreamReservedBitrate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumVideoBufferDelayMilliseconds':
          ?maximumVideoBufferDelayMilliseconds,
      'transportStreamBitrate': transportStreamBitrate,
      'transportStreamId': transportStreamId,
      'transportStreamReservedBitrate': ?transportStreamReservedBitrate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumVideoBufferDelayMilliseconds: pulumi.decodeOptionalInput(
        map['maximumVideoBufferDelayMilliseconds'],
        pulumi.decodeInt,
      ),
      transportStreamBitrate: pulumi.decodeInput(
        map['transportStreamBitrate'],
        pulumi.decodeInt,
      ),
      transportStreamId: pulumi.decodeInput(
        map['transportStreamId'],
        pulumi.decodeInt,
      ),
      transportStreamReservedBitrate: pulumi.decodeOptionalInput(
        map['transportStreamReservedBitrate'],
        pulumi.decodeInt,
      ),
    );
  }
}
