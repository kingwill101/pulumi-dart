// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registered_domain_admin_contact.dart';
import 'registered_domain_billing_contact.dart';
import 'registered_domain_name_server.dart';
import 'registered_domain_registrant_contact.dart';
import 'registered_domain_tech_contact.dart';

/// {@template pulumi_route53_domains_registered_domain_registered_domain_args_doc}
/// The set of arguments for RegisteredDomain.
/// {@endtemplate}
/// {@macro pulumi_route53_domains_registered_domain_registered_domain_args_doc}
class const RegisteredDomainArgs({
  /// Details about the domain administrative contact. See Contact Blocks for more details.
  final pulumi.Input<RegisteredDomainAdminContact?>? adminContact,

  /// Whether domain administrative contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? adminPrivacy,

  /// Whether the domain registration is set to renew automatically. Default: `true`.
  final pulumi.Input<bool?>? autoRenew,

  /// Details about the domain billing contact. See Contact Blocks for more details.
  final pulumi.Input<RegisteredDomainBillingContact?>? billingContact,

  /// Whether domain billing contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? billingPrivacy,

  /// The name of the registered domain.
  required final pulumi.Input<String> domainName,

  /// The list of nameservers for the domain. See `nameServer` Blocks for more details.
  final pulumi.Input<List<RegisteredDomainNameServer>?>? nameServers,

  /// Details about the domain registrant. See Contact Blocks for more details.
  final pulumi.Input<RegisteredDomainRegistrantContact?>? registrantContact,

  /// Whether domain registrant contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? registrantPrivacy,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Details about the domain technical contact. See Contact Blocks for more details.
  final pulumi.Input<RegisteredDomainTechContact?>? techContact,

  /// Whether domain technical contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? techPrivacy,

  /// Whether the domain is locked for transfer. Default: `true`.
  ///
  /// &gt; **NOTE:** You must specify the same privacy setting for `adminPrivacy`, `registrantPrivacy` and `techPrivacy`.
  final pulumi.Input<bool?>? transferLock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminContact':
          ?pulumi.Input.mapOptionalInputValue<
            RegisteredDomainAdminContact,
            Map<String, dynamic>
          >(adminContact, (value) => value.toMap()),
      'adminPrivacy': ?adminPrivacy,
      'autoRenew': ?autoRenew,
      'billingContact':
          ?pulumi.Input.mapOptionalInputValue<
            RegisteredDomainBillingContact,
            Map<String, dynamic>
          >(billingContact, (value) => value.toMap()),
      'billingPrivacy': ?billingPrivacy,
      'domainName': domainName,
      'nameServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegisteredDomainNameServer>,
            List<Map<String, dynamic>>
          >(
            nameServers,
            (value) =>
                pulumi.Input.encodeList<
                  RegisteredDomainNameServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registrantContact':
          ?pulumi.Input.mapOptionalInputValue<
            RegisteredDomainRegistrantContact,
            Map<String, dynamic>
          >(registrantContact, (value) => value.toMap()),
      'registrantPrivacy': ?registrantPrivacy,
      'tags': ?tags,
      'techContact':
          ?pulumi.Input.mapOptionalInputValue<
            RegisteredDomainTechContact,
            Map<String, dynamic>
          >(techContact, (value) => value.toMap()),
      'techPrivacy': ?techPrivacy,
      'transferLock': ?transferLock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminContact: pulumi.decodeOptionalObjectInput(
        map['adminContact'],
        RegisteredDomainAdminContact.fromMap,
      ),
      adminPrivacy: pulumi.decodeOptionalInput(
        map['adminPrivacy'],
        pulumi.decodeBool,
      ),
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      billingContact: pulumi.decodeOptionalObjectInput(
        map['billingContact'],
        RegisteredDomainBillingContact.fromMap,
      ),
      billingPrivacy: pulumi.decodeOptionalInput(
        map['billingPrivacy'],
        pulumi.decodeBool,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) =>
            pulumi.decodeObjectList(value, RegisteredDomainNameServer.fromMap),
      ),
      registrantContact: pulumi.decodeOptionalObjectInput(
        map['registrantContact'],
        RegisteredDomainRegistrantContact.fromMap,
      ),
      registrantPrivacy: pulumi.decodeOptionalInput(
        map['registrantPrivacy'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      techContact: pulumi.decodeOptionalObjectInput(
        map['techContact'],
        RegisteredDomainTechContact.fromMap,
      ),
      techPrivacy: pulumi.decodeOptionalInput(
        map['techPrivacy'],
        pulumi.decodeBool,
      ),
      transferLock: pulumi.decodeOptionalInput(
        map['transferLock'],
        pulumi.decodeBool,
      ),
    );
  }
}
