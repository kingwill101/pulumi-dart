// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_none_input.dart';
import 'domain_devices_audio_none_output.dart';

class const DomainDevicesAudioNone({
  /// Configures the output settings for the None audio device.
  final pulumi.Input<DomainDevicesAudioNoneInput?>? input,

  /// Configures the output settings for the None audio device.
  final pulumi.Input<DomainDevicesAudioNoneOutput?>? output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioNoneInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioNoneOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioNoneInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioNoneOutput.fromMap,
      ),
    );
  }
}
