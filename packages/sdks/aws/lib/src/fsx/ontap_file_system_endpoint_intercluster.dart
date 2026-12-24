// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OntapFileSystemEndpointIntercluster({
  /// Domain Name Service (DNS) name for the file system. You can mount your file system using its DNS name.
  final pulumi.Input<String?>? dnsName,

  /// IP addresses of the file system endpoint.
  final pulumi.Input<List<String>?>? ipAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dnsName': ?dnsName, 'ipAddresses': ?ipAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
