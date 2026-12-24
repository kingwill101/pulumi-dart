// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_avail_blanking_avail_blanking_image.dart';

class const ChannelEncoderSettingsAvailBlanking({
  /// Blanking image to be used. See `availBlankingImage` Block for details.
  final pulumi.Input<ChannelEncoderSettingsAvailBlankingAvailBlankingImage?>?
  availBlankingImage,

  /// When set to `enabled`, causes video, audio, and captions to be blanked when insertion metadata is added.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availBlankingImage':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAvailBlankingAvailBlankingImage,
            Map<String, dynamic>
          >(availBlankingImage, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availBlankingImage: pulumi.decodeOptionalObjectInput(
        map['availBlankingImage'],
        ChannelEncoderSettingsAvailBlankingAvailBlankingImage.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
