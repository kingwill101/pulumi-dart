// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multiplex_program_multiplex_program_settings_service_descriptor.dart';
import 'multiplex_program_multiplex_program_settings_video_settings.dart';

class const MultiplexProgramMultiplexProgramSettings({
  /// Enum for preferred channel pipeline. Options are `CURRENTLY_ACTIVE`, `PIPELINE_0`, or `PIPELINE_1`.
  required final pulumi.Input<String> preferredChannelPipeline,

  /// Unique program number.
  required final pulumi.Input<int> programNumber,

  /// Service Descriptor. See `serviceDescriptor` Block for more details.
  final pulumi.Input<
    MultiplexProgramMultiplexProgramSettingsServiceDescriptor?
  >?
  serviceDescriptor,

  /// Video settings. See `videoSettings` Block for more details.
  final pulumi.Input<MultiplexProgramMultiplexProgramSettingsVideoSettings?>?
  videoSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preferredChannelPipeline': preferredChannelPipeline,
      'programNumber': programNumber,
      'serviceDescriptor':
          ?pulumi.Input.mapOptionalInputValue<
            MultiplexProgramMultiplexProgramSettingsServiceDescriptor,
            Map<String, dynamic>
          >(serviceDescriptor, (value) => value.toMap()),
      'videoSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MultiplexProgramMultiplexProgramSettingsVideoSettings,
            Map<String, dynamic>
          >(videoSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredChannelPipeline: pulumi.decodeInput(
        map['preferredChannelPipeline'],
        pulumi.decodeString,
      ),
      programNumber: pulumi.decodeInput(map['programNumber'], pulumi.decodeInt),
      serviceDescriptor: pulumi.decodeOptionalObjectInput(
        map['serviceDescriptor'],
        MultiplexProgramMultiplexProgramSettingsServiceDescriptor.fromMap,
      ),
      videoSettings: pulumi.decodeOptionalObjectInput(
        map['videoSettings'],
        MultiplexProgramMultiplexProgramSettingsVideoSettings.fromMap,
      ),
    );
  }
}
