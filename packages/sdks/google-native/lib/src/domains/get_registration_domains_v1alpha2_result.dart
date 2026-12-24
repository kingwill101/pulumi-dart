// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_settings_response_domains_v1alpha2.dart';
import 'dns_settings_response_domains_v1alpha2.dart';
import 'management_settings_response_domains_v1alpha2.dart';

/// Result data returned by getRegistration.
class const GetRegistrationDomainsV1alpha2Result({
  /// Settings for contact information linked to the `Registration`. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureContactSettings` method.
  final ContactSettingsResponseDomainsV1alpha2? contactSettings,

  /// The creation timestamp of the `Registration` resource.
  final String? createTime,

  /// Settings controlling the DNS configuration of the `Registration`. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureDnsSettings` method.
  final DnsSettingsResponseDomainsV1alpha2? dnsSettings,

  /// Immutable. The domain name. Unicode domain names must be expressed in Punycode format.
  final String? domainName,

  /// The expiration timestamp of the `Registration`.
  final String? expireTime,

  /// The set of issues with the `Registration` that require attention.
  final List<String>? issues,

  /// Set of labels associated with the `Registration`.
  final Map<String, String>? labels,

  /// Settings for management of the `Registration`, including renewal, billing, and transfer. You cannot update these with the `UpdateRegistration` method. To update these settings, use the `ConfigureManagementSettings` method.
  final ManagementSettingsResponseDomainsV1alpha2? managementSettings,

  /// Name of the `Registration` resource, in the format `projects/*/locations/*/registrations/`.
  final String? name,

  /// Pending contact settings for the `Registration`. Updates to the `contact_settings` field that change its `registrant_contact` or `privacy` fields require email confirmation by the `registrant_contact` before taking effect. This field is set only if there are pending updates to the `contact_settings` that have not been confirmed. To confirm the changes, the `registrant_contact` must follow the instructions in the email they receive.
  final ContactSettingsResponseDomainsV1alpha2? pendingContactSettings,

  /// The reason the domain registration failed. Only set for domains in REGISTRATION_FAILED state.
  final String? registerFailureReason,

  /// The state of the `Registration`
  final String? state,

  /// Set of options for the `contact_settings.privacy` field that this `Registration` supports.
  final List<String>? supportedPrivacy,

  /// Deprecated: For more information, see [Cloud Domains feature deprecation](https://cloud.google.com/domains/docs/deprecations/feature-deprecations) The reason the domain transfer failed. Only set for domains in TRANSFER_FAILED state.
  final String? transferFailureReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactSettings': ?contactSettings?.toMap(),
      'createTime': ?createTime,
      'dnsSettings': ?dnsSettings?.toMap(),
      'domainName': ?domainName,
      'expireTime': ?expireTime,
      'issues': ?issues,
      'labels': ?labels,
      'managementSettings': ?managementSettings?.toMap(),
      'name': ?name,
      'pendingContactSettings': ?pendingContactSettings?.toMap(),
      'registerFailureReason': ?registerFailureReason,
      'state': ?state,
      'supportedPrivacy': ?supportedPrivacy,
      'transferFailureReason': ?transferFailureReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactSettings: pulumi.decodeNullableObject(
        map['contactSettings'],
        ContactSettingsResponseDomainsV1alpha2.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dnsSettings: pulumi.decodeNullableObject(
        map['dnsSettings'],
        DnsSettingsResponseDomainsV1alpha2.fromMap,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      issues: pulumi.decodeOptional(
        map['issues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      managementSettings: pulumi.decodeNullableObject(
        map['managementSettings'],
        ManagementSettingsResponseDomainsV1alpha2.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pendingContactSettings: pulumi.decodeNullableObject(
        map['pendingContactSettings'],
        ContactSettingsResponseDomainsV1alpha2.fromMap,
      ),
      registerFailureReason: pulumi.decodeOptional(
        map['registerFailureReason'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      supportedPrivacy: pulumi.decodeOptional(
        map['supportedPrivacy'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transferFailureReason: pulumi.decodeOptional(
        map['transferFailureReason'],
        pulumi.decodeString,
      ),
    );
  }
}
