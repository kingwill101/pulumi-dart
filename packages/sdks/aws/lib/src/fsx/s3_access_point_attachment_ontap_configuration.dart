// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_access_point_attachment_ontap_configuration_file_system_identity.dart';

class const S3AccessPointAttachmentOntapConfiguration({
  /// File system user identity to use for authorizing file read and write requests that are made using the S3 access point. See `ontap_configuration.file_system_identity` Block for details.
  required final pulumi.Input<
    S3AccessPointAttachmentOntapConfigurationFileSystemIdentity
  >
  fileSystemIdentity,

  /// ID of the FSx for NetApp ONTAP volume to which the S3 access point is attached. The file system must run NetApp ONTAP version 9.17.1 or later.
  required final pulumi.Input<String> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemIdentity':
          pulumi.Input.mapInputValue<
            S3AccessPointAttachmentOntapConfigurationFileSystemIdentity,
            Map<String, dynamic>
          >(fileSystemIdentity, (value) => value.toMap()),
      'volumeId': volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemIdentity: pulumi.decodeObjectInput(
        map['fileSystemIdentity'],
        S3AccessPointAttachmentOntapConfigurationFileSystemIdentity.fromMap,
      ),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
    );
  }
}
