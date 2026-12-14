// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser {
  /// Name of the Windows user. Up to 256 characters. Supports Active Directory users.
  final pulumi.Input<String> name;

  /// Creates a new [S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser].
  /// [name] Name of the Windows user. Up to 256 characters. Supports Active Directory users.
  const S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser({
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
    };
  }

  factory S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser.fromMap(Map<String, dynamic> map) {
    return S3AccessPointAttachmentOntapConfigurationFileSystemIdentityWindowsUser(
      name: pulumi.Input.fromValue(map['name'] as String),
    );
  }
}
