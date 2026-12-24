// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_jack_input_settings.dart';

class const DomainDevicesAudioJackInput({
  final pulumi.Input<double?>? bufferLength,

  /// Sets the client name for the Jack audio output.
  final pulumi.Input<String?>? clientName,

  /// Specifies the connection ports for the Jack audio output.
  final pulumi.Input<String?>? connectPorts,

  /// Sets the exact client name for the Jack audio output.
  final pulumi.Input<String?>? exactName,
  final pulumi.Input<String?>? fixedSettings,
  final pulumi.Input<String?>? mixingEngine,

  /// Sets the server name for the Jack audio output.
  final pulumi.Input<String?>? serverName,
  final pulumi.Input<DomainDevicesAudioJackInputSettings?>? settings,
  final pulumi.Input<double?>? voices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferLength': ?bufferLength,
      'clientName': ?clientName,
      'connectPorts': ?connectPorts,
      'exactName': ?exactName,
      'fixedSettings': ?fixedSettings,
      'mixingEngine': ?mixingEngine,
      'serverName': ?serverName,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioJackInputSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'voices': ?voices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bufferLength: pulumi.decodeOptionalInput(
        map['bufferLength'],
        pulumi.decodeNumber,
      ),
      clientName: pulumi.decodeOptionalInput(
        map['clientName'],
        pulumi.decodeString,
      ),
      connectPorts: pulumi.decodeOptionalInput(
        map['connectPorts'],
        pulumi.decodeString,
      ),
      exactName: pulumi.decodeOptionalInput(
        map['exactName'],
        pulumi.decodeString,
      ),
      fixedSettings: pulumi.decodeOptionalInput(
        map['fixedSettings'],
        pulumi.decodeString,
      ),
      mixingEngine: pulumi.decodeOptionalInput(
        map['mixingEngine'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        DomainDevicesAudioJackInputSettings.fromMap,
      ),
      voices: pulumi.decodeOptionalInput(map['voices'], pulumi.decodeNumber),
    );
  }
}
