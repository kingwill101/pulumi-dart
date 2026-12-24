// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OpenZfsFileSystemRootVolumeConfigurationNfsExportsClientConfiguration({
  /// Value that specifies who can mount the file system. You can provide a wildcard character (*), an IP address (0.0.0.0), or a CIDR address (192.0.2.0/24. By default, Amazon FSx uses the wildcard character when specifying the client.
  required final pulumi.Input<String> clients,

  /// Options to use when mounting the file system. Maximum of 20 items. See the [Linux NFS exports man page](https://linux.die.net/man/5/exports) for more information. `crossmount` and `sync` are used by default.
  required final pulumi.Input<List<String>> options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clients': clients, 'options': options};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clients: pulumi.decodeInput(map['clients'], pulumi.decodeString),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
