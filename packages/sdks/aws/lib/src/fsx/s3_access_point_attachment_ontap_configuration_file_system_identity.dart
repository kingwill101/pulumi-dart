// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 's3_access_point_attachment_ontap_configuration_file_system_identity_unix_user.dart';
import 's3_access_point_attachment_ontap_configuration_file_system_identity_windows_user.dart';

class S3AccessPointAttachmentOntapConfigurationFileSystemIdentity {
  /// FSx for OpenZFS user identity type. Valid values: `POSIX`.
  final pulumi.Input<String> type;
  /// UNIX user identity for file system operations. Exactly one of `unixUser` or `windowsUser` must be specified. See `ontap_configuration.file_system_identity.unix_user` Block for details.
  final pulumi.Input<S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser?>? unixUser;
  /// Windows user identity for file system operations. Exactly one of `unixUser` or `windowsUser` must be specified. See `ontap_configuration.file_system_identity.windows_user` Block for details.
  final pulumi.Input<S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser?>? windowsUser;

  /// Creates a new [S3AccessPointAttachmentOntapConfigurationFileSystemIdentity].
  /// [type] FSx for OpenZFS user identity type. Valid values: `POSIX`.
  /// [unixUser] UNIX user identity for file system operations. Exactly one of `unixUser` or `windowsUser` must be specified. See `ontap_configuration.file_system_identity.unix_user` Block for details.
  /// [windowsUser] Windows user identity for file system operations. Exactly one of `unixUser` or `windowsUser` must be specified. See `ontap_configuration.file_system_identity.windows_user` Block for details.
  const S3AccessPointAttachmentOntapConfigurationFileSystemIdentity({
    required this.type,
    this.unixUser,
    this.windowsUser,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'unixUser': ?pulumi.Input.mapOptionalInputValue<S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser, Map<String, dynamic>>(unixUser, (value) => value.toMap()),
      'windowsUser': ?pulumi.Input.mapOptionalInputValue<S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser, Map<String, dynamic>>(windowsUser, (value) => value.toMap()),
    };
  }

  factory S3AccessPointAttachmentOntapConfigurationFileSystemIdentity.fromMap(Map<String, dynamic> map) {
    return S3AccessPointAttachmentOntapConfigurationFileSystemIdentity(
      type: pulumi.Input.fromValue(map['type'] as String),
      unixUser: (() { final guardedValue = map['unixUser']; if (guardedValue == null) return null; return pulumi.Input.fromValue(S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      windowsUser: (() { final guardedValue = map['windowsUser']; if (guardedValue == null) return null; return pulumi.Input.fromValue(S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
