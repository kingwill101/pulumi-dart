// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_dbus_input.dart';
import 'domain_devices_audio_dbus_output.dart';

class const DomainDevicesAudioDbus({
  /// Configures the output settings for the D-Bus audio device.
  final pulumi.Input<DomainDevicesAudioDbusInput?>? input,

  /// Configures the output settings for the D-Bus audio device.
  final pulumi.Input<DomainDevicesAudioDbusOutput?>? output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioDbusInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioDbusOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DomainDevicesAudioDbusInput.fromMap,
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        DomainDevicesAudioDbusOutput.fromMap,
      ),
    );
  }
}
