// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_spice_output_settings.dart';

class const DomainDevicesAudioSpiceOutput({
  final pulumi.Input<double?>? bufferLength,
  final pulumi.Input<String?>? fixedSettings,
  final pulumi.Input<String?>? mixingEngine,
  final pulumi.Input<DomainDevicesAudioSpiceOutputSettings?>? settings,
  final pulumi.Input<double?>? voices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferLength': ?bufferLength,
      'fixedSettings': ?fixedSettings,
      'mixingEngine': ?mixingEngine,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioSpiceOutputSettings,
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
        DomainDevicesAudioSpiceOutputSettings.fromMap,
      ),
      voices: pulumi.decodeOptionalInput(map['voices'], pulumi.decodeNumber),
    );
  }
}
