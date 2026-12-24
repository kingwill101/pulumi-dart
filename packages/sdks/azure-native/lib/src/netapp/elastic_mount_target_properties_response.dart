// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains all the information needed to mount an elastic volume
class const ElasticMountTargetPropertiesResponse({
  /// The mount target's IPv4 address, used to mount the volume
  required final pulumi.Input<String> ipAddress,

  /// The SMB server's Fully Qualified Domain Name, FQDN
  required final pulumi.Input<String> smbServerFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'smbServerFqdn': smbServerFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      smbServerFqdn: pulumi.decodeInput(
        map['smbServerFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
