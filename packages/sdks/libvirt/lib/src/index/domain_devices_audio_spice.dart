// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_spice_input.dart';
import 'domain_devices_audio_spice_output.dart';

class const DomainDevicesAudioSpice({
  /// Specifies the output settings for the SPICE audio backend.
  final pulumi.Input<DomainDevicesAudioSpiceInput?>? input,

  /// Specifies the output settings for the SPICE audio backend.
  final pulumi.Input<DomainDevicesAudioSpiceOutput?>? output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioSpiceInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioSpiceOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioSpiceInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioSpiceOutput.fromMap,
      ),
    );
  }
}
