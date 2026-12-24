// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_jack_input.dart';
import 'domain_devices_audio_jack_output.dart';

class const DomainDevicesAudioJack({
  /// Configures the output settings for the Jack audio device.
  final pulumi.Input<DomainDevicesAudioJackInput?>? input,

  /// Configures the output settings for the Jack audio device.
  final pulumi.Input<DomainDevicesAudioJackOutput?>? output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioJackInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioJackOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioJackInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioJackOutput.fromMap,
      ),
    );
  }
}
