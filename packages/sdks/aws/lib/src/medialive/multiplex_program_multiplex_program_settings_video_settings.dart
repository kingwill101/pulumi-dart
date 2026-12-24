// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multiplex_program_multiplex_program_settings_video_settings_statmux_settings.dart';

class const MultiplexProgramMultiplexProgramSettingsVideoSettings({
  /// Constant bitrate value.
  final pulumi.Input<int?>? constantBitrate,

  /// Statmux settings. See `statmuxSettings` Block for more details.
  final pulumi.Input<
    MultiplexProgramMultiplexProgramSettingsVideoSettingsStatmuxSettings?
  >?
  statmuxSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constantBitrate': ?constantBitrate,
      'statmuxSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MultiplexProgramMultiplexProgramSettingsVideoSettingsStatmuxSettings,
            Map<String, dynamic>
          >(statmuxSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constantBitrate: pulumi.decodeOptionalInput(
        map['constantBitrate'],
        pulumi.decodeInt,
      ),
      statmuxSettings: pulumi.decodeOptionalObjectInput(
        map['statmuxSettings'],
        MultiplexProgramMultiplexProgramSettingsVideoSettingsStatmuxSettings
            .fromMap,
      ),
    );
  }
}
