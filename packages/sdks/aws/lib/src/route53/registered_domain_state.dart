// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registered_domain_admin_contact.dart';
import 'registered_domain_billing_contact.dart';
import 'registered_domain_name_server.dart';
import 'registered_domain_registrant_contact.dart';
import 'registered_domain_tech_contact.dart';

/// Input properties used for looking up and filtering RegisteredDomain resources.
class const RegisteredDomainState({
  /// Email address to contact to report incorrect contact information for a domain, to report that the domain is being used to send spam, to report that someone is cybersquatting on a domain name, or report some other type of abuse.
  final pulumi.Input<String?>? abuseContactEmail,

  /// Phone number for reporting abuse.
  final pulumi.Input<String?>? abuseContactPhone,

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

  /// The date when the domain was created as found in the response to a WHOIS query.
  final pulumi.Input<String?>? creationDate,

  /// The name of the registered domain.
  final pulumi.Input<String?>? domainName,

  /// The date when the registration for the domain is set to expire.
  final pulumi.Input<String?>? expirationDate,

  /// The list of nameservers for the domain. See `nameServer` Blocks for more details.
  final pulumi.Input<List<RegisteredDomainNameServer>?>? nameServers,

  /// Details about the domain registrant. See Contact Blocks for more details.
  final pulumi.Input<RegisteredDomainRegistrantContact?>? registrantContact,

  /// Whether domain registrant contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? registrantPrivacy,

  /// Name of the registrar of the domain as identified in the registry.
  final pulumi.Input<String?>? registrarName,

  /// Web address of the registrar.
  final pulumi.Input<String?>? registrarUrl,

  /// Reseller of the domain.
  final pulumi.Input<String?>? reseller,

  /// List of [domain name status codes](https://www.icann.org/resources/pages/epp-status-codes-2014-06-16-en).
  final pulumi.Input<List<String>?>? statusLists,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Details about the domain technical contact. See Contact Blocks for more details.
  final pulumi.Input<RegisteredDomainTechContact?>? techContact,

  /// Whether domain technical contact information is concealed from WHOIS queries. Default: `true`.
  final pulumi.Input<bool?>? techPrivacy,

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
      'creationDate': ?creationDate,
      'domainName': ?domainName,
      'expirationDate': ?expirationDate,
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
      'registrarName': ?registrarName,
      'registrarUrl': ?registrarUrl,
      'reseller': ?reseller,
      'statusLists': ?statusLists,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'techContact':
          ?pulumi.Input.mapOptionalInputValue<
            RegisteredDomainTechContact,
            Map<String, dynamic>
          >(techContact, (value) => value.toMap()),
      'techPrivacy': ?techPrivacy,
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
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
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
      registrarName: pulumi.decodeOptionalInput(
        map['registrarName'],
        pulumi.decodeString,
      ),
      registrarUrl: pulumi.decodeOptionalInput(
        map['registrarUrl'],
        pulumi.decodeString,
      ),
      reseller: pulumi.decodeOptionalInput(
        map['reseller'],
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
