// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_settings.dart';
import 'dns_settings.dart';
import 'management_settings.dart';
import 'money.dart';
import 'registration_contact_notices_item.dart';
import 'registration_domain_notices_item.dart';

/// {@template pulumi_domains_v1_registration_args_doc}
/// The set of arguments for Registration.
/// {@endtemplate}
/// {@macro pulumi_domains_v1_registration_args_doc}
class const RegistrationArgs({
  /// The list of contact notices that the caller acknowledges. The notices needed here depend on the values specified in `registration.contact_settings`.
  final pulumi.Input<List<RegistrationContactNoticesItem>?>? contactNotices,

  /// Settings for contact information linked to the `Registration`. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureContactSettings` method.
  required final pulumi.Input<ContactSettings> contactSettings,

  /// Settings controlling the DNS configuration of the `Registration`. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureDnsSettings` method.
  final pulumi.Input<DnsSettings?>? dnsSettings,

  /// Immutable. The domain name. Unicode domain names must be expressed in Punycode format.
  required final pulumi.Input<String> domainName,

  /// The list of domain notices that you acknowledge. Call `RetrieveRegisterParameters` to see the notices that need acknowledgement.
  final pulumi.Input<List<RegistrationDomainNoticesItem>?>? domainNotices,

  /// Set of labels associated with the `Registration`.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Settings for management of the `Registration`, including renewal, billing, and transfer. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureManagementSettings` method.
  final pulumi.Input<ManagementSettings?>? managementSettings,
  final pulumi.Input<String?>? project,

  /// When true, only validation is performed, without actually registering the domain. Follows: https://cloud.google.com/apis/design/design_patterns#request_validation
  final pulumi.Input<bool?>? validateOnly,

  /// Yearly price to register or renew the domain. The value that should be put here can be obtained from RetrieveRegisterParameters or SearchDomains calls.
  required final pulumi.Input<Money> yearlyPrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactNotices':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistrationContactNoticesItem>,
            List<String>
          >(
            contactNotices,
            (value) =>
                pulumi.Input.encodeList<RegistrationContactNoticesItem, String>(
                  value,
                  (value) => value.wireValue,
                ),
          ),
      'contactSettings':
          pulumi.Input.mapInputValue<ContactSettings, Map<String, dynamic>>(
            contactSettings,
            (value) => value.toMap(),
          ),
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'domainName': domainName,
      'domainNotices':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistrationDomainNoticesItem>,
            List<String>
          >(
            domainNotices,
            (value) =>
                pulumi.Input.encodeList<RegistrationDomainNoticesItem, String>(
                  value,
                  (value) => value.wireValue,
                ),
          ),
      'labels': ?labels,
      'location': ?location,
      'managementSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementSettings,
            Map<String, dynamic>
          >(managementSettings, (value) => value.toMap()),
      'project': ?project,
      'validateOnly': ?validateOnly,
      'yearlyPrice': pulumi.Input.mapInputValue<Money, Map<String, dynamic>>(
        yearlyPrice,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactNotices: pulumi.decodeOptionalInput(
        map['contactNotices'],
        (value) => pulumi.decodeEnumList(
          value,
          RegistrationContactNoticesItem.fromValue,
        ),
      ),
      contactSettings: pulumi.decodeObjectInput(
        map['contactSettings'],
        ContactSettings.fromMap,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        DnsSettings.fromMap,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainNotices: pulumi.decodeOptionalInput(
        map['domainNotices'],
        (value) => pulumi.decodeEnumList(
          value,
          RegistrationDomainNoticesItem.fromValue,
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
        ManagementSettings.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      validateOnly: pulumi.decodeOptionalInput(
        map['validateOnly'],
        pulumi.decodeBool,
      ),
      yearlyPrice: pulumi.decodeObjectInput(map['yearlyPrice'], Money.fromMap),
    );
  }
}
