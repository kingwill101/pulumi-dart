// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_pulse_audio_input.dart';
import 'domain_devices_audio_pulse_audio_output.dart';

class const DomainDevicesAudioPulseAudio({
  /// Configures the output settings for the PipeWire audio device.
  final pulumi.Input<DomainDevicesAudioPulseAudioInput?>? input,

  /// Configures the output settings for the PipeWire audio device.
  final pulumi.Input<DomainDevicesAudioPulseAudioOutput?>? output,

  /// Specifies the server name for the PulseAudio audio backend configuration.
  final pulumi.Input<String?>? serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioPulseAudioInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioPulseAudioOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'serverName': ?serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioPulseAudioInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioPulseAudioOutput.fromMap,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
    );
  }
}
