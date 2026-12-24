// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains all the information needed to mount a cache
class const CacheMountTargetPropertiesResponse({
  /// The mount target's IPv4 address, used to mount the cache.
  required final pulumi.Input<String> ipAddress,

  /// UUID v4 used to identify the MountTarget
  required final pulumi.Input<String> mountTargetId,

  /// The SMB server's Fully Qualified Domain Name, FQDN
  required final pulumi.Input<String> smbServerFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'mountTargetId': mountTargetId,
      'smbServerFqdn': smbServerFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      mountTargetId: pulumi.decodeInput(
        map['mountTargetId'],
        pulumi.decodeString,
      ),
      smbServerFqdn: pulumi.decodeInput(
        map['smbServerFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
