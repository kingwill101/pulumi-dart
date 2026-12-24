// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_hostdev_subsys_scsi_source_iscsi_auth_secret.dart';

class const DomainDevicesHostdevSubsysScsiSourceIscsiAuth({
  /// Specifies the secret used for authenticating the iSCSI connection.
  final pulumi.Input<DomainDevicesHostdevSubsysScsiSourceIscsiAuthSecret?>?
  secret,

  /// Sets the username for iSCSI authentication.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesHostdevSubsysScsiSourceIscsiAuthSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        DomainDevicesHostdevSubsysScsiSourceIscsiAuthSecret.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
