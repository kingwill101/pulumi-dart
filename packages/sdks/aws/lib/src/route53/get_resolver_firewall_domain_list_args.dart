// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_get_resolver_firewall_domain_list_get_resolver_firewall_domain_list_args_doc}
/// Arguments for getResolverFirewallDomainList.
/// {@endtemplate}
/// {@macro pulumi_route53_get_resolver_firewall_domain_list_get_resolver_firewall_domain_list_args_doc}
class const GetResolverFirewallDomainListArgs({
  /// The ID of the domain list.
  required final pulumi.Input<String> firewallDomainListId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallDomainListId': firewallDomainListId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallDomainListId: pulumi.decodeInput(
        map['firewallDomainListId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
