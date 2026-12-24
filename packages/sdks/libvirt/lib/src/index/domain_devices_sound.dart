// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_sound_acpi.dart';
import 'domain_devices_sound_alias.dart';
import 'domain_devices_sound_audio.dart';
import 'domain_devices_sound_codec.dart';
import 'domain_devices_sound_driver.dart';

class const DomainDevicesSound({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesSoundAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesSoundAlias?>? alias,

  /// This field specifies the audio configuration for the sound device in the guest domain.
  final pulumi.Input<DomainDevicesSoundAudio?>? audio,

  /// This field configures the codec settings for the audio device in the domain.
  final pulumi.Input<List<DomainDevicesSoundCodec>?>? codecs,

  /// This field sets the driver configuration for the sound device in the domain.
  final pulumi.Input<DomainDevicesSoundDriver?>? driver,

  /// This field specifies the model of the sound device in the guest domain configuration.
  required final pulumi.Input<String> model,

  /// Configures whether the sound device supports multi-channel audio output.
  final pulumi.Input<String?>? multiChannel,

  /// Sets the number of audio streams supported by the sound device.
  final pulumi.Input<double?>? streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSoundAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSoundAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'audio':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSoundAudio,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'codecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesSoundCodec>,
            List<Map<String, dynamic>>
          >(
            codecs,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesSoundCodec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSoundDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'model': model,
      'multiChannel': ?multiChannel,
      'streams': ?streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesSoundAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesSoundAlias.fromMap,
      ),
      audio: pulumi.decodeOptionalObjectInput(
        map['audio'],
        DomainDevicesSoundAudio.fromMap,
      ),
      codecs: pulumi.decodeOptionalInput(
        map['codecs'],
        (value) =>
            pulumi.decodeObjectList(value, DomainDevicesSoundCodec.fromMap),
      ),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        DomainDevicesSoundDriver.fromMap,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      multiChannel: pulumi.decodeOptionalInput(
        map['multiChannel'],
        pulumi.decodeString,
      ),
      streams: pulumi.decodeOptionalInput(map['streams'], pulumi.decodeNumber),
    );
  }
}
