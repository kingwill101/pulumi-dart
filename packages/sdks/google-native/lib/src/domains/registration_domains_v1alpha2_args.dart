// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_settings_domains_v1alpha2.dart';
import 'dns_settings_domains_v1alpha2.dart';
import 'management_settings_domains_v1alpha2.dart';
import 'money_domains_v1alpha2.dart';
import 'registration_contact_notices_item_domains_v1alpha2.dart';
import 'registration_domain_notices_item_domains_v1alpha2.dart';

/// {@template pulumi_domains_v1alpha2_registration_domains_v1alpha2_args_doc}
/// The set of arguments for Registration.
/// {@endtemplate}
/// {@macro pulumi_domains_v1alpha2_registration_domains_v1alpha2_args_doc}
class const RegistrationDomainsV1alpha2Args({
  /// The list of contact notices that the caller acknowledges. The notices needed here depend on the values specified in `registration.contact_settings`.
  final pulumi.Input<List<RegistrationContactNoticesItemDomainsV1alpha2>?>?
  contactNotices,

  /// Settings for contact information linked to the `Registration`. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureContactSettings` method.
  required final pulumi.Input<ContactSettingsDomainsV1alpha2> contactSettings,

  /// Settings controlling the DNS configuration of the `Registration`. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureDnsSettings` method.
  final pulumi.Input<DnsSettingsDomainsV1alpha2?>? dnsSettings,

  /// Immutable. The domain name. Unicode domain names must be expressed in Punycode format.
  required final pulumi.Input<String> domainName,

  /// The list of domain notices that you acknowledge. Call `RetrieveRegisterParameters` to see the notices that need acknowledgement.
  final pulumi.Input<List<RegistrationDomainNoticesItemDomainsV1alpha2>?>?
  domainNotices,

  /// Set of labels associated with the `Registration`.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Settings for management of the `Registration`, including renewal, billing, and transfer. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureManagementSettings` method.
  final pulumi.Input<ManagementSettingsDomainsV1alpha2?>? managementSettings,
  final pulumi.Input<String?>? project,

  /// When true, only validation is performed, without actually registering the domain. Follows: https://cloud.google.com/apis/design/design_patterns#request_validation
  final pulumi.Input<bool?>? validateOnly,

  /// Yearly price to register or renew the domain. The value that should be put here can be obtained from RetrieveRegisterParameters or SearchDomains calls.
  required final pulumi.Input<MoneyDomainsV1alpha2> yearlyPrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactNotices':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistrationContactNoticesItemDomainsV1alpha2>,
            List<String>
          >(
            contactNotices,
            (value) =>
                pulumi.Input.encodeList<
                  RegistrationContactNoticesItemDomainsV1alpha2,
                  String
                >(value, (value) => value.wireValue),
          ),
      'contactSettings':
          pulumi.Input.mapInputValue<
            ContactSettingsDomainsV1alpha2,
            Map<String, dynamic>
          >(contactSettings, (value) => value.toMap()),
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DnsSettingsDomainsV1alpha2,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'domainName': domainName,
      'domainNotices':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistrationDomainNoticesItemDomainsV1alpha2>,
            List<String>
          >(
            domainNotices,
            (value) =>
                pulumi.Input.encodeList<
                  RegistrationDomainNoticesItemDomainsV1alpha2,
                  String
                >(value, (value) => value.wireValue),
          ),
      'labels': ?labels,
      'location': ?location,
      'managementSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementSettingsDomainsV1alpha2,
            Map<String, dynamic>
          >(managementSettings, (value) => value.toMap()),
      'project': ?project,
      'validateOnly': ?validateOnly,
      'yearlyPrice':
          pulumi.Input.mapInputValue<
            MoneyDomainsV1alpha2,
            Map<String, dynamic>
          >(yearlyPrice, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactNotices: pulumi.decodeOptionalInput(
        map['contactNotices'],
        (value) => pulumi.decodeEnumList(
          value,
          RegistrationContactNoticesItemDomainsV1alpha2.fromValue,
        ),
      ),
      contactSettings: pulumi.decodeObjectInput(
        map['contactSettings'],
        ContactSettingsDomainsV1alpha2.fromMap,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        DnsSettingsDomainsV1alpha2.fromMap,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainNotices: pulumi.decodeOptionalInput(
        map['domainNotices'],
        (value) => pulumi.decodeEnumList(
          value,
          RegistrationDomainNoticesItemDomainsV1alpha2.fromValue,
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementSettings: pulumi.decodeOptionalObjectInput(
        map['managementSettings'],
        ManagementSettingsDomainsV1alpha2.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      validateOnly: pulumi.decodeOptionalInput(
        map['validateOnly'],
        pulumi.decodeBool,
      ),
      yearlyPrice: pulumi.decodeObjectInput(
        map['yearlyPrice'],
        MoneyDomainsV1alpha2.fromMap,
      ),
    );
  }
}
