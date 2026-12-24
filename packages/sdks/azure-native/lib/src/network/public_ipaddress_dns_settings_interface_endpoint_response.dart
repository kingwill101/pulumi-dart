// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains FQDN of the DNS record associated with the public IP address
class const PublicIPAddressDnsSettingsInterfaceEndpointResponse({
  /// Gets or sets the Domain name label.The concatenation of the domain name label and the regionalized DNS zone make up the fully qualified domain name associated with the public IP address. If a domain name label is specified, an A DNS record is created for the public IP in the Microsoft Azure DNS system.
  final pulumi.Input<String?>? domainNameLabel,

  /// Gets the FQDN, Fully qualified domain name of the A DNS record associated with the public IP. This is the concatenation of the domainNameLabel and the regionalized DNS zone.
  final pulumi.Input<String?>? fqdn,

  /// Gets or Sets the Reverse FQDN. A user-visible, fully qualified domain name that resolves to this public IP address. If the reverseFqdn is specified, then a PTR DNS record is created pointing from the IP address in the in-addr.arpa domain to the reverse FQDN.
  final pulumi.Input<String?>? reverseFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNameLabel': ?domainNameLabel,
      'fqdn': ?fqdn,
      'reverseFqdn': ?reverseFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNameLabel: pulumi.decodeOptionalInput(
        map['domainNameLabel'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      reverseFqdn: pulumi.decodeOptionalInput(
        map['reverseFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
