// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_oss_input.dart';
import 'domain_devices_audio_oss_output.dart';

class const DomainDevicesAudioOss({
  /// Sets the DSP policy for the OSS audio device.
  final pulumi.Input<double?>? dspPolicy,

  /// Configures the exclusivity for the OSS audio device.
  final pulumi.Input<String?>? exclusive,

  /// Configures the output settings for the OSS audio device.
  final pulumi.Input<DomainDevicesAudioOssInput?>? input,

  /// Configures the output settings for the OSS audio device.
  final pulumi.Input<DomainDevicesAudioOssOutput?>? output,

  /// Enables or disables mmap for the OSS audio device.
  final pulumi.Input<String?>? tryMMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dspPolicy': ?dspPolicy,
      'exclusive': ?exclusive,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioOssInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioOssOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'tryMMap': ?tryMMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dspPolicy: pulumi.decodeOptionalInput(
        map['dspPolicy'],
        pulumi.decodeNumber,
      ),
      exclusive: pulumi.decodeOptionalInput(
        map['exclusive'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioOssInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioOssOutput.fromMap,
      ),
      tryMMap: pulumi.decodeOptionalInput(map['tryMMap'], pulumi.decodeString),
    );
  }
}
