// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_global_configuration_input_loss_behavior_input_loss_image_slate.dart';

class const ChannelEncoderSettingsGlobalConfigurationInputLossBehavior({
  /// Amount of time, in milliseconds, to display black video when the input is lost.
  final pulumi.Input<int?>? blackFrameMsec,

  /// Color to display, as a hexadecimal RGBA value, when `inputLossImageType` is `color`.
  final pulumi.Input<String?>? inputLossImageColor,

  /// Image to display when `inputLossImageType` is `slate`. See `inputLossImageSlate` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsGlobalConfigurationInputLossBehaviorInputLossImageSlate?
  >?
  inputLossImageSlate,

  /// Whether to display a solid color or a slate image when input is lost.
  final pulumi.Input<String?>? inputLossImageType,

  /// Amount of time, in milliseconds, to repeat the previous picture when the input is lost.
  final pulumi.Input<int?>? repeatFrameMsec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blackFrameMsec': ?blackFrameMsec,
      'inputLossImageColor': ?inputLossImageColor,
      'inputLossImageSlate':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsGlobalConfigurationInputLossBehaviorInputLossImageSlate,
            Map<String, dynamic>
          >(inputLossImageSlate, (value) => value.toMap()),
      'inputLossImageType': ?inputLossImageType,
      'repeatFrameMsec': ?repeatFrameMsec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blackFrameMsec: pulumi.decodeOptionalInput(
        map['blackFrameMsec'],
        pulumi.decodeInt,
      ),
      inputLossImageColor: pulumi.decodeOptionalInput(
        map['inputLossImageColor'],
        pulumi.decodeString,
      ),
      inputLossImageSlate: pulumi.decodeOptionalObjectInput(
        map['inputLossImageSlate'],
        ChannelEncoderSettingsGlobalConfigurationInputLossBehaviorInputLossImageSlate
            .fromMap,
      ),
      inputLossImageType: pulumi.decodeOptionalInput(
        map['inputLossImageType'],
        pulumi.decodeString,
      ),
      repeatFrameMsec: pulumi.decodeOptionalInput(
        map['repeatFrameMsec'],
        pulumi.decodeInt,
      ),
    );
  }
}
