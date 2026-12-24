// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_oss_output_settings.dart';

class const DomainDevicesAudioOssOutput({
  /// Sets the number of output buffers for the OSS audio device.
  final pulumi.Input<double?>? bufferCount,
  final pulumi.Input<double?>? bufferLength,

  /// Sets the device node for the OSS audio output.
  final pulumi.Input<String?>? dev,
  final pulumi.Input<String?>? fixedSettings,
  final pulumi.Input<String?>? mixingEngine,
  final pulumi.Input<DomainDevicesAudioOssOutputSettings?>? settings,

  /// Configures polling for the OSS audio output.
  final pulumi.Input<String?>? tryPoll,
  final pulumi.Input<double?>? voices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferCount': ?bufferCount,
      'bufferLength': ?bufferLength,
      'dev': ?dev,
      'fixedSettings': ?fixedSettings,
      'mixingEngine': ?mixingEngine,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioOssOutputSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'tryPoll': ?tryPoll,
      'voices': ?voices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bufferCount: pulumi.decodeOptionalInput(
        map['bufferCount'],
        pulumi.decodeNumber,
      ),
      bufferLength: pulumi.decodeOptionalInput(
        map['bufferLength'],
        pulumi.decodeNumber,
      ),
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
      fixedSettings: pulumi.decodeOptionalInput(
        map['fixedSettings'],
        pulumi.decodeString,
      ),
      mixingEngine: pulumi.decodeOptionalInput(
        map['mixingEngine'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        DomainDevicesAudioOssOutputSettings.fromMap,
      ),
      tryPoll: pulumi.decodeOptionalInput(map['tryPoll'], pulumi.decodeString),
      voices: pulumi.decodeOptionalInput(map['voices'], pulumi.decodeNumber),
    );
  }
}
