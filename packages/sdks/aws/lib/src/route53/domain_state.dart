// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_admin_contact.dart';
import 'domain_billing_contact.dart';
import 'domain_name_server.dart';
import 'domain_registrant_contact.dart';
import 'domain_tech_contact.dart';
import 'domain_timeouts.dart';

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// Email address to contact to report incorrect contact information for a domain, to report that the domain is being used to send spam, to report that someone is cybersquatting on a domain name, or report some other type of abuse.
  final pulumi.Input<String?>? abuseContactEmail,

  /// Phone number for reporting abuse.
  final pulumi.Input<String?>? abuseContactPhone,

  /// Details about the domain administrative contact. See Contact Blocks for more details.
  final pulumi.Input<DomainAdminContact?>? adminContact,

  /// Whether domain administrative contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? adminPrivacy,

  /// Whether the domain registration is set to renew automatically. Default: `true`.
  final pulumi.Input<bool?>? autoRenew,

  /// Details about the domain billing contact. See Contact Blocks for more details.
  final pulumi.Input<List<DomainBillingContact>?>? billingContacts,

  /// Whether domain billing contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? billingPrivacy,

  /// The date when the domain was created as found in the response to a WHOIS query.
  final pulumi.Input<String?>? creationDate,

  /// The name of the domain.
  final pulumi.Input<String?>? domainName,

  /// The number of years that you want to register the domain for. Domains are registered for a minimum of one year. Increasing the duration renews the domain.
  final pulumi.Input<int?>? durationInYears,

  /// The date when the registration for the domain is set to expire.
  final pulumi.Input<String?>? expirationDate,

  /// The ID of the public Route 53 hosted zone created for the domain. This hosted zone is deleted when the domain is deregistered.
  final pulumi.Input<String?>? hostedZoneId,

  /// The list of nameservers for the domain. See `nameServer` Blocks for more details.
  final pulumi.Input<List<DomainNameServer>?>? nameServers,

  /// Details about the domain registrant. See Contact Blocks for more details.
  final pulumi.Input<DomainRegistrantContact?>? registrantContact,

  /// Whether domain registrant contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? registrantPrivacy,

  /// Name of the registrar of the domain as identified in the registry.
  final pulumi.Input<String?>? registrarName,

  /// Web address of the registrar.
  final pulumi.Input<String?>? registrarUrl,

  /// List of [domain name status codes](https://www.icann.org/resources/pages/epp-status-codes-2014-06-16-en).
  final pulumi.Input<List<String>?>? statusLists,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Details about the domain technical contact. See Contact Blocks for more details.
  final pulumi.Input<DomainTechContact?>? techContact,

  /// Whether domain technical contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? techPrivacy,
  final pulumi.Input<DomainTimeouts?>? timeouts,

  /// Whether the domain is locked for transfer. Default: `true`.
  ///
  /// &gt; **NOTE:** You must specify the same privacy setting for `adminPrivacy`, `registrantPrivacy` and `techPrivacy`.
  final pulumi.Input<bool?>? transferLock,

  /// The last updated date of the domain as found in the response to a WHOIS query.
  final pulumi.Input<String?>? updatedDate,

  /// The fully qualified name of the WHOIS server that can answer the WHOIS query for the domain.
  final pulumi.Input<String?>? whoisServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abuseContactEmail': ?abuseContactEmail,
      'abuseContactPhone': ?abuseContactPhone,
      'adminContact':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAdminContact,
            Map<String, dynamic>
          >(adminContact, (value) => value.toMap()),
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
      'creationDate': ?creationDate,
      'domainName': ?domainName,
      'durationInYears': ?durationInYears,
      'expirationDate': ?expirationDate,
      'hostedZoneId': ?hostedZoneId,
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
          ?pulumi.Input.mapOptionalInputValue<
            DomainRegistrantContact,
            Map<String, dynamic>
          >(registrantContact, (value) => value.toMap()),
      'registrantPrivacy': ?registrantPrivacy,
      'registrarName': ?registrarName,
      'registrarUrl': ?registrarUrl,
      'statusLists': ?statusLists,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'techContact':
          ?pulumi.Input.mapOptionalInputValue<
            DomainTechContact,
            Map<String, dynamic>
          >(techContact, (value) => value.toMap()),
      'techPrivacy': ?techPrivacy,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DomainTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transferLock': ?transferLock,
      'updatedDate': ?updatedDate,
      'whoisServer': ?whoisServer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abuseContactEmail: pulumi.decodeOptionalInput(
        map['abuseContactEmail'],
        pulumi.decodeString,
      ),
      abuseContactPhone: pulumi.decodeOptionalInput(
        map['abuseContactPhone'],
        pulumi.decodeString,
      ),
      adminContact: pulumi.decodeOptionalObjectInput(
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
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      durationInYears: pulumi.decodeOptionalInput(
        map['durationInYears'],
        pulumi.decodeInt,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) => pulumi.decodeObjectList(value, DomainNameServer.fromMap),
      ),
      registrantContact: pulumi.decodeOptionalObjectInput(
        map['registrantContact'],
        DomainRegistrantContact.fromMap,
      ),
      registrantPrivacy: pulumi.decodeOptionalInput(
        map['registrantPrivacy'],
        pulumi.decodeBool,
      ),
      registrarName: pulumi.decodeOptionalInput(
        map['registrarName'],
        pulumi.decodeString,
      ),
      registrarUrl: pulumi.decodeOptionalInput(
        map['registrarUrl'],
        pulumi.decodeString,
      ),
      statusLists: pulumi.decodeOptionalInput(
        map['statusLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      techContact: pulumi.decodeOptionalObjectInput(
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
      updatedDate: pulumi.decodeOptionalInput(
        map['updatedDate'],
        pulumi.decodeString,
      ),
      whoisServer: pulumi.decodeOptionalInput(
        map['whoisServer'],
        pulumi.decodeString,
      ),
    );
  }
}
