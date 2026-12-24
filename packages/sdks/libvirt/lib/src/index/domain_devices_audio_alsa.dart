// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_alsa_input.dart';
import 'domain_devices_audio_alsa_output.dart';

class const DomainDevicesAudioAlsa({
  /// Configures the output settings for the ALSA audio device.
  final pulumi.Input<DomainDevicesAudioAlsaInput?>? input,

  /// Configures the output settings for the ALSA audio device.
  final pulumi.Input<DomainDevicesAudioAlsaOutput?>? output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioAlsaInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioAlsaOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioAlsaInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioAlsaOutput.fromMap,
      ),
    );
  }
}
