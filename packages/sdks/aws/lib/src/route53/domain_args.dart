// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_admin_contact.dart';
import 'domain_billing_contact.dart';
import 'domain_name_server.dart';
import 'domain_registrant_contact.dart';
import 'domain_tech_contact.dart';
import 'domain_timeouts.dart';

/// {@template pulumi_route53_domains_domain_domain_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_route53_domains_domain_domain_args_doc}
class const DomainArgs({
  /// Details about the domain administrative contact. See Contact Blocks for more details.
  required final pulumi.Input<DomainAdminContact> adminContact,

  /// Whether domain administrative contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? adminPrivacy,

  /// Whether the domain registration is set to renew automatically. Default: `true`.
  final pulumi.Input<bool?>? autoRenew,

  /// Details about the domain billing contact. See Contact Blocks for more details.
  final pulumi.Input<List<DomainBillingContact>?>? billingContacts,

  /// Whether domain billing contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? billingPrivacy,

  /// The name of the domain.
  required final pulumi.Input<String> domainName,

  /// The number of years that you want to register the domain for. Domains are registered for a minimum of one year. Increasing the duration renews the domain.
  final pulumi.Input<int?>? durationInYears,

  /// The list of nameservers for the domain. See `nameServer` Blocks for more details.
  final pulumi.Input<List<DomainNameServer>?>? nameServers,

  /// Details about the domain registrant. See Contact Blocks for more details.
  required final pulumi.Input<DomainRegistrantContact> registrantContact,

  /// Whether domain registrant contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? registrantPrivacy,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Details about the domain technical contact. See Contact Blocks for more details.
  required final pulumi.Input<DomainTechContact> techContact,

  /// Whether domain technical contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? techPrivacy,
  final pulumi.Input<DomainTimeouts?>? timeouts,

  /// Whether the domain is locked for transfer. Default: `true`.
  ///
  /// &gt; **NOTE:** You must specify the same privacy setting for `adminPrivacy`, `registrantPrivacy` and `techPrivacy`.
  final pulumi.Input<bool?>? transferLock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminContact':
          pulumi.Input.mapInputValue<DomainAdminContact, Map<String, dynamic>>(
            adminContact,
            (value) => value.toMap(),
          ),
      'adminPrivacy': ?adminPrivacy,
      'autoRenew': ?autoRenew,
      'billingContacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainBillingContact>,
            List<Map<String, dynamic>>
          >(
            billingContacts,
            (value) =>
                pulumi.Input.encodeList<
                  DomainBillingContact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'billingPrivacy': ?billingPrivacy,
      'domainName': domainName,
      'durationInYears': ?durationInYears,
      'nameServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainNameServer>,
            List<Map<String, dynamic>>
          >(
            nameServers,
            (value) =>
                pulumi.Input.encodeList<DomainNameServer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'registrantContact':
          pulumi.Input.mapInputValue<
            DomainRegistrantContact,
            Map<String, dynamic>
          >(registrantContact, (value) => value.toMap()),
      'registrantPrivacy': ?registrantPrivacy,
      'tags': ?tags,
      'techContact':
          pulumi.Input.mapInputValue<DomainTechContact, Map<String, dynamic>>(
            techContact,
            (value) => value.toMap(),
          ),
      'techPrivacy': ?techPrivacy,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DomainTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transferLock': ?transferLock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminContact: pulumi.decodeObjectInput(
        map['adminContact'],
        DomainAdminContact.fromMap,
      ),
      adminPrivacy: pulumi.decodeOptionalInput(
        map['adminPrivacy'],
        pulumi.decodeBool,
      ),
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      billingContacts: pulumi.decodeOptionalInput(
        map['billingContacts'],
        (value) => pulumi.decodeObjectList(value, DomainBillingContact.fromMap),
      ),
      billingPrivacy: pulumi.decodeOptionalInput(
        map['billingPrivacy'],
        pulumi.decodeBool,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      durationInYears: pulumi.decodeOptionalInput(
        map['durationInYears'],
        pulumi.decodeInt,
      ),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) => pulumi.decodeObjectList(value, DomainNameServer.fromMap),
      ),
      registrantContact: pulumi.decodeObjectInput(
        map['registrantContact'],
        DomainRegistrantContact.fromMap,
      ),
      registrantPrivacy: pulumi.decodeOptionalInput(
        map['registrantPrivacy'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      techContact: pulumi.decodeObjectInput(
        map['techContact'],
        DomainTechContact.fromMap,
      ),
      techPrivacy: pulumi.decodeOptionalInput(
        map['techPrivacy'],
        pulumi.decodeBool,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DomainTimeouts.fromMap,
      ),
      transferLock: pulumi.decodeOptionalInput(
        map['transferLock'],
        pulumi.decodeBool,
      ),
    );
  }
}
