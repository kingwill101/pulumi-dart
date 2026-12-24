// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_access_point_attachment_ontap_configuration_file_system_identity_unix_user.dart';
import 's3_access_point_attachment_ontap_configuration_file_system_identity_windows_user.dart';

class const S3AccessPointAttachmentOntapConfigurationFileSystemIdentity({
  /// FSx for OpenZFS user identity type. Valid values: `POSIX`.
  required final pulumi.Input<String> type,

  /// UNIX user identity for file system operations. Exactly one of `unixUser` or `windowsUser` must be specified. See `ontap_configuration.file_system_identity.unix_user` Block for details.
  final pulumi.Input<
    S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser?
  >?
  unixUser,

  /// Windows user identity for file system operations. Exactly one of `unixUser` or `windowsUser` must be specified. See `ontap_configuration.file_system_identity.windows_user` Block for details.
  final pulumi.Input<
    S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser?
  >?
  windowsUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'unixUser':
          ?pulumi.Input.mapOptionalInputValue<
            S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser,
            Map<String, dynamic>
          >(unixUser, (value) => value.toMap()),
      'windowsUser':
          ?pulumi.Input.mapOptionalInputValue<
            S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser,
            Map<String, dynamic>
          >(windowsUser, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unixUser: pulumi.decodeOptionalObjectInput(
        map['unixUser'],
        S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser
            .fromMap,
      ),
      windowsUser: pulumi.decodeOptionalObjectInput(
        map['windowsUser'],
        S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser
            .fromMap,
      ),
    );
  }
}
