// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_alsa_output_settings.dart';

class const DomainDevicesAudioAlsaOutput({
  final pulumi.Input<double?>? bufferLength,

  /// Sets the device node for the ALSA audio output.
  final pulumi.Input<String?>? dev,
  final pulumi.Input<String?>? fixedSettings,
  final pulumi.Input<String?>? mixingEngine,
  final pulumi.Input<DomainDevicesAudioAlsaOutputSettings?>? settings,
  final pulumi.Input<double?>? voices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferLength': ?bufferLength,
      'dev': ?dev,
      'fixedSettings': ?fixedSettings,
      'mixingEngine': ?mixingEngine,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioAlsaOutputSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'voices': ?voices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bufferLength: pulumi.decodeOptionalInput(
        map['bufferLength'],
        pulumi.decodeNumber,
      ),
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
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
        DomainDevicesAudioAlsaOutputSettings.fromMap,
      ),
      voices: pulumi.decodeOptionalInput(map['voices'], pulumi.decodeNumber),
    );
  }
}
