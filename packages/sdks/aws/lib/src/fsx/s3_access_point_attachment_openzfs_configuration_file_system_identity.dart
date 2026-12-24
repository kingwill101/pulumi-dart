// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_access_point_attachment_openzfs_configuration_file_system_identity_posix_user.dart';

class const S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentity({
  /// UID and GIDs of the file system POSIX user. See `posixUser` Block for details.
  final pulumi.Input<
    S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityPosixUser?
  >?
  posixUser,

  /// FSx for OpenZFS user identity type. Valid values: `POSIX`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'posixUser':
          ?pulumi.Input.mapOptionalInputValue<
            S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityPosixUser,
            Map<String, dynamic>
          >(posixUser, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      posixUser: pulumi.decodeOptionalObjectInput(
        map['posixUser'],
        S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityPosixUser
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
