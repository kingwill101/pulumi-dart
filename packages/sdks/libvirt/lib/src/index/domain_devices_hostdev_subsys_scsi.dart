// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_scsi_source.dart';

class const DomainDevicesHostdevSubsysScsi({
  /// Indicates whether raw I/O access is enabled for the SCSI device.
  final pulumi.Input<String?>? rawIo,

  /// Specifies if the SCSI device is set to read-only mode.
  final pulumi.Input<bool?>? readOnly,

  /// Controls whether SCSI generic I/O is enabled for the device.
  final pulumi.Input<String?>? sgio,

  /// Indicates if the SCSI device can be shared among different guests.
  final pulumi.Input<bool?>? shareable,

  /// Specifies the source configuration for the SCSI device being passed through.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rawIo': ?rawIo,
      'readOnly': ?readOnly,
      'sgio': ?sgio,
      'shareable': ?shareable,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rawIo: pulumi.decodeOptionalInput(map['rawIo'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      sgio: pulumi.decodeOptionalInput(map['sgio'], pulumi.decodeString),
      shareable: pulumi.decodeOptionalInput(
        map['shareable'],
        pulumi.decodeBool,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesHostdevSubsysScsiSource.fromMap,
      ),
    );
  }
}
