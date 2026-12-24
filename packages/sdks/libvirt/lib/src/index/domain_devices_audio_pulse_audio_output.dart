// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_pulse_audio_output_settings.dart';

class const DomainDevicesAudioPulseAudioOutput({
  final pulumi.Input<double?>? bufferLength,
  final pulumi.Input<String?>? fixedSettings,

  /// Sets the output latency for the PipeWire audio device.
  final pulumi.Input<double?>? latency,
  final pulumi.Input<String?>? mixingEngine,

  /// Sets the name for the PipeWire audio output.
  final pulumi.Input<String?>? name,
  final pulumi.Input<DomainDevicesAudioPulseAudioOutputSettings?>? settings,

  /// Sets the stream name for the PipeWire audio output.
  final pulumi.Input<String?>? streamName,
  final pulumi.Input<double?>? voices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferLength': ?bufferLength,
      'fixedSettings': ?fixedSettings,
      'latency': ?latency,
      'mixingEngine': ?mixingEngine,
      'name': ?name,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioPulseAudioOutputSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'streamName': ?streamName,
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
      latency: pulumi.decodeOptionalInput(map['latency'], pulumi.decodeNumber),
      mixingEngine: pulumi.decodeOptionalInput(
        map['mixingEngine'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        DomainDevicesAudioPulseAudioOutputSettings.fromMap,
      ),
      streamName: pulumi.decodeOptionalInput(
        map['streamName'],
        pulumi.decodeString,
      ),
      voices: pulumi.decodeOptionalInput(map['voices'], pulumi.decodeNumber),
    );
  }
}
