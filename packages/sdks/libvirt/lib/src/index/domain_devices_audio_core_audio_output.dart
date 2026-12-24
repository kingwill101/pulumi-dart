// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_core_audio_output_settings.dart';

class const DomainDevicesAudioCoreAudioOutput({
  /// Sets the number of output buffers for the CoreAudio audio device.
  final pulumi.Input<double?>? bufferCount,
  final pulumi.Input<double?>? bufferLength,
  final pulumi.Input<String?>? fixedSettings,
  final pulumi.Input<String?>? mixingEngine,
  final pulumi.Input<DomainDevicesAudioCoreAudioOutputSettings?>? settings,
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
            DomainDevicesAudioCoreAudioOutputSettings,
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
        DomainDevicesAudioCoreAudioOutputSettings.fromMap,
      ),
      voices: pulumi.decodeOptionalInput(map['voices'], pulumi.decodeNumber),
    );
  }
}
