// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_scsi_host_source.dart';

class const DomainDevicesHostdevSubsysScsiHost({
  /// Sets the model attribute for the SCSI host device.
  final pulumi.Input<String?>? model,

  /// Specifies the source configuration for the SCSI host device.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiHostSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'model': ?model,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiHostSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesHostdevSubsysScsiHostSource.fromMap,
      ),
    );
  }
}
