// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultiplexProgramMultiplexProgramSettingsVideoSettingsStatmuxSettings({
  /// Maximum bitrate.
  final pulumi.Input<int?>? maximumBitrate,

  /// Minimum bitrate.
  final pulumi.Input<int?>? minimumBitrate,

  /// Priority value.
  final pulumi.Input<int?>? priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumBitrate': ?maximumBitrate,
      'minimumBitrate': ?minimumBitrate,
      'priority': ?priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumBitrate: pulumi.decodeOptionalInput(
        map['maximumBitrate'],
        pulumi.decodeInt,
      ),
      minimumBitrate: pulumi.decodeOptionalInput(
        map['minimumBitrate'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
    );
  }
}
