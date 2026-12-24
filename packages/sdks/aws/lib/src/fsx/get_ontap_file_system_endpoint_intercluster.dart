// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOntapFileSystemEndpointIntercluster({
  /// File system's DNS name. You can mount your file system using its DNS name.
  required final pulumi.Input<String> dnsName,

  /// IP addresses of the file system endpoint.
  required final pulumi.Input<List<String>> ipAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dnsName': dnsName, 'ipAddresses': ipAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
