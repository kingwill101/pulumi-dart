// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_domainservices_service_trust_service_trust_args_doc}
/// The set of arguments for ServiceTrust.
/// {@endtemplate}
/// {@macro pulumi_domainservices_service_trust_service_trust_args_doc}
class const ServiceTrustArgs({
  /// The ID of the Active Directory Domain Service. Changing this forces a new Active Directory Domain Service Trust to be created.
  required final pulumi.Input<String> domainServiceId,

  /// The name which should be used for this Active Directory Domain Service Trust. Changing this forces a new Active Directory Domain Service Trust to be created.
  final pulumi.Input<String?>? name,

  /// The password of the inbound trust set in the on-premise Active Directory Domain Service.
  required final pulumi.Input<String> password,

  /// Specifies a list of DNS IPs that are used to resolve the on-premise Active Directory Domain Service.
  required final pulumi.Input<List<String>> trustedDomainDnsIps,

  /// The FQDN of the on-premise Active Directory Domain Service.
  required final pulumi.Input<String> trustedDomainFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainServiceId': domainServiceId,
      'name': ?name,
      'password': password,
      'trustedDomainDnsIps': trustedDomainDnsIps,
      'trustedDomainFqdn': trustedDomainFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainServiceId: pulumi.decodeInput(
        map['domainServiceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      trustedDomainDnsIps: pulumi.decodeInput(
        map['trustedDomainDnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedDomainFqdn: pulumi.decodeInput(
        map['trustedDomainFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
