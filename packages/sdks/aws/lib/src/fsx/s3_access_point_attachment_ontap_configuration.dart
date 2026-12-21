// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 's3_access_point_attachment_ontap_configuration_file_system_identity.dart';

class S3AccessPointAttachmentOntapConfiguration {
  /// File system user identity to use for authorizing file read and write requests that are made using the S3 access point. See `ontap_configuration.file_system_identity` Block for details.
  final pulumi.Input<S3AccessPointAttachmentOntapConfigurationFileSystemIdentity> fileSystemIdentity;
  /// ID of the FSx for NetApp ONTAP volume to which the S3 access point is attached. The file system must run NetApp ONTAP version 9.17.1 or later.
  final pulumi.Input<String> volumeId;

  /// Creates a new [S3AccessPointAttachmentOntapConfiguration].
  /// [fileSystemIdentity] File system user identity to use for authorizing file read and write requests that are made using the S3 access point. See `ontap_configuration.file_system_identity` Block for details.
  /// [volumeId] ID of the FSx for NetApp ONTAP volume to which the S3 access point is attached. The file system must run NetApp ONTAP version 9.17.1 or later.
  const S3AccessPointAttachmentOntapConfiguration({
    required this.fileSystemIdentity,
    required this.volumeId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemIdentity': pulumi.Input.mapInputValue<S3AccessPointAttachmentOntapConfigurationFileSystemIdentity, Map<String, dynamic>>(fileSystemIdentity, (value) => value.toMap()),
      'volumeId': volumeId,
    };
  }

  factory S3AccessPointAttachmentOntapConfiguration.fromMap(Map<String, dynamic> map) {
    return S3AccessPointAttachmentOntapConfiguration(
      fileSystemIdentity: pulumi.Input.fromValue(S3AccessPointAttachmentOntapConfigurationFileSystemIdentity.fromMap((map['fileSystemIdentity']! as Map).cast<String, dynamic>())),
      volumeId: pulumi.Input.fromValue(map['volumeId'] as String),
    );
  }
}
