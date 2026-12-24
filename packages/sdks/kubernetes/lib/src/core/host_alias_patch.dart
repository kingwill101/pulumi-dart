// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HostAlias holds the mapping between IP and hostnames that will be injected as an entry in the pod's hosts file.
class const HostAliasPatch({
  /// Hostnames for the above IP address.
  final pulumi.Input<List<String>?>? hostnames,

  /// IP address of the host file entry.
  final pulumi.Input<String?>? ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostnames': ?hostnames, 'ip': ?ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostnames: pulumi.decodeOptionalInput(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
    );
  }
}
