// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_scsi_source_iscsi_auth.dart';
import 'domain_devices_hostdev_subsys_scsi_source_iscsi_host.dart';
import 'domain_devices_hostdev_subsys_scsi_source_iscsi_initiator.dart';

class const DomainDevicesHostdevSubsysScsiSourceIscsi({
  /// Configures authentication settings for the iSCSI source.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSourceIscsiAuth?>? auth,

  /// Configures the iSCSI host settings for the device source.
  final pulumi.Input<List<DomainDevicesHostdevSubsysScsiSourceIscsiHost>?>?
  hosts,

  /// Configures the iSCSI initiator settings for the device source.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSourceIscsiInitiator?>?
  initiator,

  /// Specifies the name for the iSCSI source configuration.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSourceIscsiAuth,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesHostdevSubsysScsiSourceIscsiHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesHostdevSubsysScsiSourceIscsiHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initiator':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSourceIscsiInitiator,
            Map<String, dynamic>
          >(initiator, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        DomainDevicesHostdevSubsysScsiSourceIscsiAuth.fromMap,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesHostdevSubsysScsiSourceIscsiHost.fromMap,
        ),
      ),
      initiator: pulumi.decodeOptionalObjectInput(
        map['initiator'],
        DomainDevicesHostdevSubsysScsiSourceIscsiInitiator.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
