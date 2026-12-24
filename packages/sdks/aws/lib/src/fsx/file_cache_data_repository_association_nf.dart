// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FileCacheDataRepositoryAssociationNf({
  /// Up to 2 IP addresses of DNS servers used to resolve the NFS file system domain name.
  final pulumi.Input<List<String>?>? dnsIps,

  /// Version of the NFS protocol of the NFS data repository. The only supported value is `NFS3`.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dnsIps': ?dnsIps, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsIps: pulumi.decodeOptionalInput(
        map['dnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
