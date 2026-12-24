// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains custom Dns resolution configuration from customer.
class const CustomDnsConfigPropertiesFormatResponse({
  /// Fqdn that resolves to private endpoint ip address.
  final pulumi.Input<String?>? fqdn,

  /// A list of private ip addresses of the private endpoint.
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
