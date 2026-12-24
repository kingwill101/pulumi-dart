// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_scsi_source_iscsi_initiator_iqn.dart';

class const DomainDevicesHostdevSubsysScsiSourceIscsiInitiator({
  /// Defines the IQN (iSCSI Qualified Name) for the iSCSI initiator.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSourceIscsiInitiatorIqn?>?
  iqn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iqn':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSourceIscsiInitiatorIqn,
            Map<String, dynamic>
          >(iqn, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iqn: pulumi.decodeOptionalObjectInput(
        map['iqn'],
        DomainDevicesHostdevSubsysScsiSourceIscsiInitiatorIqn.fromMap,
      ),
    );
  }
}
