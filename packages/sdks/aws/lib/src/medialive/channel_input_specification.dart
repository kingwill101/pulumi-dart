// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputSpecification({
  /// Codec to use for the input.
  required final pulumi.Input<String> codec,

  /// Maximum input resolution.
  required final pulumi.Input<String> inputResolution,

  /// Maximum input bitrate for an input.
  required final pulumi.Input<String> maximumBitrate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codec': codec,
      'inputResolution': inputResolution,
      'maximumBitrate': maximumBitrate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codec: pulumi.decodeInput(map['codec'], pulumi.decodeString),
      inputResolution: pulumi.decodeInput(
        map['inputResolution'],
        pulumi.decodeString,
      ),
      maximumBitrate: pulumi.decodeInput(
        map['maximumBitrate'],
        pulumi.decodeString,
      ),
    );
  }
}
