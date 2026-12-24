// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointCustomDnsConfig({
  /// The fully qualified domain name to the `privateDnsZone`.
  final pulumi.Input<String?>? fqdn,

  /// A list of all IP Addresses that map to the `privateDnsZone` fqdn.
  final pulumi.Input<List<String>?>? ipAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fqdn': ?fqdn, 'ipAddresses': ?ipAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
