// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser {
  /// Name of the UNIX user. Up to 256 characters.
  final pulumi.Input<String> name;

  /// Creates a new [S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser].
  /// [name] Name of the UNIX user. Up to 256 characters.
  const S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser({
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
    };
  }

  factory S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser.fromMap(Map<String, dynamic> map) {
    return S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUser(
      name: pulumi.Input.fromValue(map['name'] as String),
    );
  }
}
