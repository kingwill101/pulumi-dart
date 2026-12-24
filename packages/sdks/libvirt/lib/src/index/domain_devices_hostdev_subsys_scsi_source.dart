// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_scsi_source_host.dart';
import 'domain_devices_hostdev_subsys_scsi_source_iscsi.dart';

class const DomainDevicesHostdevSubsysScsiSource({
  /// Configures the host settings for the SCSI device source.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSourceHost?>? host,

  /// Defines the iSCSI source parameters for the SCSI device.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSourceIscsi?>? iscsi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSourceHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'iscsi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSourceIscsi,
            Map<String, dynamic>
          >(iscsi, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalObjectInput(
        map['host'],
        DomainDevicesHostdevSubsysScsiSourceHost.fromMap,
      ),
      iscsi: pulumi.decodeOptionalObjectInput(
        map['iscsi'],
        DomainDevicesHostdevSubsysScsiSourceIscsi.fromMap,
      ),
    );
  }
}
