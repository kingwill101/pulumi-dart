// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_scsi_source_host_adapter.dart';
import 'domain_devices_hostdev_subsys_scsi_source_host_address.dart';

class const DomainDevicesHostdevSubsysScsiSourceHost({
  /// Defines the adapter settings for the SCSI host source.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSourceHostAdapter?>? adapter,

  /// Specifies the address settings for the SCSI host source.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSourceHostAddress?>? address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapter':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSourceHostAdapter,
            Map<String, dynamic>
          >(adapter, (value) => value.toMap()),
      'address':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSourceHostAddress,
            Map<String, dynamic>
          >(address, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapter: pulumi.decodeOptionalObjectInput(
        map['adapter'],
        DomainDevicesHostdevSubsysScsiSourceHostAdapter.fromMap,
      ),
      address: pulumi.decodeOptionalObjectInput(
        map['address'],
        DomainDevicesHostdevSubsysScsiSourceHostAddress.fromMap,
      ),
    );
  }
}
