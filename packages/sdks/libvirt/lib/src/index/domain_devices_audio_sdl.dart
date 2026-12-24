// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_sdl_input.dart';
import 'domain_devices_audio_sdl_output.dart';

class const DomainDevicesAudioSdl({
  /// Sets the driver for the SDL audio backend configuration.
  final pulumi.Input<String?>? driver,

  /// Specifies the output settings for the SDL audio backend.
  final pulumi.Input<DomainDevicesAudioSdlInput?>? input,

  /// Specifies the output settings for the SDL audio backend.
  final pulumi.Input<DomainDevicesAudioSdlOutput?>? output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driver': ?driver,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioSdlInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioSdlOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioSdlInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioSdlOutput.fromMap,
      ),
    );
  }
}
