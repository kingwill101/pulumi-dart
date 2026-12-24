// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_audio_alsa.dart';
import 'domain_devices_audio_core_audio.dart';
import 'domain_devices_audio_dbus.dart';
import 'domain_devices_audio_file.dart';
import 'domain_devices_audio_jack.dart';
import 'domain_devices_audio_none.dart';
import 'domain_devices_audio_oss.dart';
import 'domain_devices_audio_pipe_wire.dart';
import 'domain_devices_audio_pulse_audio.dart';
import 'domain_devices_audio_sdl.dart';
import 'domain_devices_audio_spice.dart';

class const DomainDevicesAudio({
  /// Configures ALSA audio settings for the domain, enabling audio playback and recording using the ALSA framework.
  final pulumi.Input<DomainDevicesAudioAlsa?>? alsa,

  /// Configures the CoreAudio audio device for the guest.
  final pulumi.Input<DomainDevicesAudioCoreAudio?>? coreAudio,

  /// Configures the D-Bus audio device for the guest.
  final pulumi.Input<DomainDevicesAudioDbus?>? dbus,

  /// Configures the file-based audio device for the guest.
  final pulumi.Input<DomainDevicesAudioFile?>? file,

  /// Assigns a unique identifier to the audio device.
  required final pulumi.Input<double> id,

  /// Configures the Jack audio device for the guest.
  final pulumi.Input<DomainDevicesAudioJack?>? jack,

  /// Configures the None audio device for the guest.
  final pulumi.Input<DomainDevicesAudioNone?>? none,

  /// Configures the OSS audio device for the guest.
  final pulumi.Input<DomainDevicesAudioOss?>? oss,

  /// Configures the PipeWire audio device for the guest.
  final pulumi.Input<DomainDevicesAudioPipeWire?>? pipeWire,

  /// Configures the PulseAudio audio backend for the virtual machine.
  final pulumi.Input<DomainDevicesAudioPulseAudio?>? pulseAudio,

  /// Configures the SDL audio backend for the virtual machine.
  final pulumi.Input<DomainDevicesAudioSdl?>? sdl,

  /// Configures the SPICE audio backend for the virtual machine.
  final pulumi.Input<DomainDevicesAudioSpice?>? spice,

  /// Sets the timer period for the audio devices in the configuration.
  final pulumi.Input<double?>? timerPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alsa':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioAlsa,
            Map<String, dynamic>
          >(alsa, (value) => value.toMap()),
      'coreAudio':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioCoreAudio,
            Map<String, dynamic>
          >(coreAudio, (value) => value.toMap()),
      'dbus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioDbus,
            Map<String, dynamic>
          >(dbus, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'id': id,
      'jack':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioJack,
            Map<String, dynamic>
          >(jack, (value) => value.toMap()),
      'none':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioNone,
            Map<String, dynamic>
          >(none, (value) => value.toMap()),
      'oss':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioOss,
            Map<String, dynamic>
          >(oss, (value) => value.toMap()),
      'pipeWire':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioPipeWire,
            Map<String, dynamic>
          >(pipeWire, (value) => value.toMap()),
      'pulseAudio':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioPulseAudio,
            Map<String, dynamic>
          >(pulseAudio, (value) => value.toMap()),
      'sdl':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioSdl,
            Map<String, dynamic>
          >(sdl, (value) => value.toMap()),
      'spice':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesAudioSpice,
            Map<String, dynamic>
          >(spice, (value) => value.toMap()),
      'timerPeriod': ?timerPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alsa: pulumi.decodeOptionalObjectInput(
        map['alsa'],
        DomainDevicesAudioAlsa.fromMap,
      ),
      coreAudio: pulumi.decodeOptionalObjectInput(
        map['coreAudio'],
        DomainDevicesAudioCoreAudio.fromMap,
      ),
      dbus: pulumi.decodeOptionalObjectInput(
        map['dbus'],
        DomainDevicesAudioDbus.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        DomainDevicesAudioFile.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
      jack: pulumi.decodeOptionalObjectInput(
        map['jack'],
        DomainDevicesAudioJack.fromMap,
      ),
      none: pulumi.decodeOptionalObjectInput(
        map['none'],
        DomainDevicesAudioNone.fromMap,
      ),
      oss: pulumi.decodeOptionalObjectInput(
        map['oss'],
        DomainDevicesAudioOss.fromMap,
      ),
      pipeWire: pulumi.decodeOptionalObjectInput(
        map['pipeWire'],
        DomainDevicesAudioPipeWire.fromMap,
      ),
      pulseAudio: pulumi.decodeOptionalObjectInput(
        map['pulseAudio'],
        DomainDevicesAudioPulseAudio.fromMap,
      ),
      sdl: pulumi.decodeOptionalObjectInput(
        map['sdl'],
        DomainDevicesAudioSdl.fromMap,
      ),
      spice: pulumi.decodeOptionalObjectInput(
        map['spice'],
        DomainDevicesAudioSpice.fromMap,
      ),
      timerPeriod: pulumi.decodeOptionalInput(
        map['timerPeriod'],
        pulumi.decodeNumber,
      ),
    );
  }
}
