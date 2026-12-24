// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_sdl_output_settings.dart';

class const DomainDevicesAudioSdlOutput({
  /// Defines the number of output buffers in the SDL audio configuration.
  final pulumi.Input<double?>? bufferCount,
  final pulumi.Input<double?>? bufferLength,
  final pulumi.Input<String?>? fixedSettings,
  final pulumi.Input<String?>? mixingEngine,
  final pulumi.Input<DomainDevicesAudioSdlOutputSettings?>? settings,
  final pulumi.Input<double?>? voices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferCount': ?bufferCount,
      'bufferLength': ?bufferLength,
      'fixedSettings': ?fixedSettings,
      'mixingEngine': ?mixingEngine,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioSdlOutputSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'voices': ?voices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bufferCount: pulumi.decodeOptionalInput(
        map['bufferCount'],
        pulumi.decodeNumber,
      ),
      bufferLength: pulumi.decodeOptionalInput(
        map['bufferLength'],
        pulumi.decodeNumber,
      ),
      fixedSettings: pulumi.decodeOptionalInput(
        map['fixedSettings'],
        pulumi.decodeString,
      ),
      mixingEngine: pulumi.decodeOptionalInput(
        map['mixingEngine'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        DomainDevicesAudioSdlOutputSettings.fromMap,
      ),
      voices: pulumi.decodeOptionalInput(map['voices'], pulumi.decodeNumber),
    );
  }
}
