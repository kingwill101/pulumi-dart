// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsRtmpGroupSettings({
  /// List of ad markers for this output group.
  final pulumi.Input<List<String>?>? adMarkers,

  /// Authentication scheme to use when connecting with the CDN.
  final pulumi.Input<String?>? authenticationScheme,

  /// Behavior when the content cache fills up.
  final pulumi.Input<String?>? cacheFullBehavior,

  /// Cache length, in seconds, used to calculate buffer size.
  final pulumi.Input<int?>? cacheLength,

  /// Controls the types of data that pass to `onCaptionInfo` outputs.
  final pulumi.Input<String?>? captionData,

  /// Behavior of the RTMP group if the input becomes unavailable.
  final pulumi.Input<String?>? inputLossAction,

  /// Number of seconds to wait until a restart is initiated.
  final pulumi.Input<int?>? restartDelay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adMarkers': ?adMarkers,
      'authenticationScheme': ?authenticationScheme,
      'cacheFullBehavior': ?cacheFullBehavior,
      'cacheLength': ?cacheLength,
      'captionData': ?captionData,
      'inputLossAction': ?inputLossAction,
      'restartDelay': ?restartDelay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adMarkers: pulumi.decodeOptionalInput(
        map['adMarkers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationScheme: pulumi.decodeOptionalInput(
        map['authenticationScheme'],
        pulumi.decodeString,
      ),
      cacheFullBehavior: pulumi.decodeOptionalInput(
        map['cacheFullBehavior'],
        pulumi.decodeString,
      ),
      cacheLength: pulumi.decodeOptionalInput(
        map['cacheLength'],
        pulumi.decodeInt,
      ),
      captionData: pulumi.decodeOptionalInput(
        map['captionData'],
        pulumi.decodeString,
      ),
      inputLossAction: pulumi.decodeOptionalInput(
        map['inputLossAction'],
        pulumi.decodeString,
      ),
      restartDelay: pulumi.decodeOptionalInput(
        map['restartDelay'],
        pulumi.decodeInt,
      ),
    );
  }
}
