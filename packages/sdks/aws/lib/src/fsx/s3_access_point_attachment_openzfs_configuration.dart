// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_access_point_attachment_openzfs_configuration_file_system_identity.dart';

class const S3AccessPointAttachmentOpenzfsConfiguration({
  /// File system user identity to use for authorizing file read and write requests that are made using the S3 access point. See `openzfs_configuration.file_system_identity` Block for details.
  required final pulumi.Input<
    S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentity
  >
  fileSystemIdentity,

  /// ID of the FSx for OpenZFS volume to which the S3 access point is attached.
  required final pulumi.Input<String> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemIdentity':
          pulumi.Input.mapInputValue<
            S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentity,
            Map<String, dynamic>
          >(fileSystemIdentity, (value) => value.toMap()),
      'volumeId': volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemIdentity: pulumi.decodeObjectInput(
        map['fileSystemIdentity'],
        S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentity.fromMap,
      ),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
    );
  }
}
