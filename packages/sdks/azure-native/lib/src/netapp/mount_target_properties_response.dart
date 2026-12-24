// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mount target properties
class const MountTargetPropertiesResponse({
  /// UUID v4 used to identify the MountTarget
  required final pulumi.Input<String> fileSystemId,

  /// The mount target's IPv4 address
  required final pulumi.Input<String> ipAddress,

  /// UUID v4 used to identify the MountTarget
  required final pulumi.Input<String> mountTargetId,

  /// The SMB server's Fully Qualified Domain Name, FQDN
  final pulumi.Input<String?>? smbServerFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemId': fileSystemId,
      'ipAddress': ipAddress,
      'mountTargetId': mountTargetId,
      'smbServerFqdn': ?smbServerFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      mountTargetId: pulumi.decodeInput(
        map['mountTargetId'],
        pulumi.decodeString,
      ),
      smbServerFqdn: pulumi.decodeOptionalInput(
        map['smbServerFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
