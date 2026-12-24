// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_core_audio_input.dart';
import 'domain_devices_audio_core_audio_output.dart';

class const DomainDevicesAudioCoreAudio({
  /// Configures the output settings for the CoreAudio audio device.
  final pulumi.Input<DomainDevicesAudioCoreAudioInput?>? input,

  /// Configures the output settings for the CoreAudio audio device.
  final pulumi.Input<DomainDevicesAudioCoreAudioOutput?>? output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioCoreAudioInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioCoreAudioOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioCoreAudioInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioCoreAudioOutput.fromMap,
      ),
    );
  }
}
