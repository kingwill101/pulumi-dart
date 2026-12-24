// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServiceTrust resources.
class const ServiceTrustState({
  /// The ID of the Active Directory Domain Service. Changing this forces a new Active Directory Domain Service Trust to be created.
  final pulumi.Input<String?>? domainServiceId,

  /// The name which should be used for this Active Directory Domain Service Trust. Changing this forces a new Active Directory Domain Service Trust to be created.
  final pulumi.Input<String?>? name,

  /// The password of the inbound trust set in the on-premise Active Directory Domain Service.
  final pulumi.Input<String?>? password,

  /// Specifies a list of DNS IPs that are used to resolve the on-premise Active Directory Domain Service.
  final pulumi.Input<List<String>?>? trustedDomainDnsIps,

  /// The FQDN of the on-premise Active Directory Domain Service.
  final pulumi.Input<String?>? trustedDomainFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainServiceId': ?domainServiceId,
      'name': ?name,
      'password': ?password,
      'trustedDomainDnsIps': ?trustedDomainDnsIps,
      'trustedDomainFqdn': ?trustedDomainFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainServiceId: pulumi.decodeOptionalInput(
        map['domainServiceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      trustedDomainDnsIps: pulumi.decodeOptionalInput(
        map['trustedDomainDnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedDomainFqdn: pulumi.decodeOptionalInput(
        map['trustedDomainFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
