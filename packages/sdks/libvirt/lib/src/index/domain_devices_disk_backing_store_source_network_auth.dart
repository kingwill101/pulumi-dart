// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_network_auth_secret.dart';

class const DomainDevicesDiskBackingStoreSourceNetworkAuth({
  /// Specifies the secret used for authenticating the iSCSI connection.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkAuthSecret?>?
  secret,

  /// Sets the username for iSCSI authentication.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkAuthSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        DomainDevicesDiskBackingStoreSourceNetworkAuthSecret.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
