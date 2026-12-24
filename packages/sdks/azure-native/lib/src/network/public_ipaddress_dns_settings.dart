// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ip_address_dns_settings_domain_name_label_scope.dart';

/// Contains FQDN of the DNS record associated with the public IP address.
class const PublicIPAddressDnsSettings({
  /// The domain name label. The concatenation of the domain name label and the regionalized DNS zone make up the fully qualified domain name associated with the public IP address. If a domain name label is specified, an A DNS record is created for the public IP in the Microsoft Azure DNS system.
  final pulumi.Input<String?>? domainNameLabel,

  /// The domain name label scope. If a domain name label and a domain name label scope are specified, an A DNS record is created for the public IP in the Microsoft Azure DNS system with a hashed value includes in FQDN.
  final pulumi.Input<PublicIpAddressDnsSettingsDomainNameLabelScope?>?
  domainNameLabelScope,

  /// The Fully Qualified Domain Name of the A DNS record associated with the public IP. This is the concatenation of the domainNameLabel and the regionalized DNS zone.
  final pulumi.Input<String?>? fqdn,

  /// The reverse FQDN. A user-visible, fully qualified domain name that resolves to this public IP address. If the reverseFqdn is specified, then a PTR DNS record is created pointing from the IP address in the in-addr.arpa domain to the reverse FQDN.
  final pulumi.Input<String?>? reverseFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNameLabel': ?domainNameLabel,
      'domainNameLabelScope':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIpAddressDnsSettingsDomainNameLabelScope,
            String
          >(domainNameLabelScope, (value) => value.wireValue),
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
      domainNameLabelScope: pulumi.decodeEnumOptionalInput(
        map['domainNameLabelScope'],
        PublicIpAddressDnsSettingsDomainNameLabelScope.fromValue,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      reverseFqdn: pulumi.decodeOptionalInput(
        map['reverseFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
