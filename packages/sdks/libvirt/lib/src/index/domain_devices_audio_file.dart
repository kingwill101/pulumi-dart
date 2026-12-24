// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_file_input.dart';
import 'domain_devices_audio_file_output.dart';

class const DomainDevicesAudioFile({
  /// Configures the output settings for the file-based audio device.
  final pulumi.Input<DomainDevicesAudioFileInput?>? input,

  /// Configures the output settings for the file-based audio device.
  final pulumi.Input<DomainDevicesAudioFileOutput?>? output,

  /// Sets the file path for the file-based audio device.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioFileInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioFileOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioFileInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioFileOutput.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
