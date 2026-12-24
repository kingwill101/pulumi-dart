// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_contact_settings.dart';
import 'registration_dns_settings.dart';
import 'registration_management_settings.dart';
import 'registration_yearly_price.dart';

/// Input properties used for looking up and filtering Registration resources.
class const RegistrationState({
  /// The list of contact notices that the caller acknowledges. Possible value is PUBLIC_CONTACT_DATA_ACKNOWLEDGEMENT
  final pulumi.Input<List<String>?>? contactNotices,

  /// Required. Settings for contact information linked to the Registration.
  /// Structure is documented below.
  final pulumi.Input<RegistrationContactSettings?>? contactSettings,

  /// Output only. Time at which the automation was created.
  final pulumi.Input<String?>? createTime,

  /// Settings controlling the DNS configuration of the Registration.
  /// Structure is documented below.
  final pulumi.Input<RegistrationDnsSettings?>? dnsSettings,

  /// Required. The domain name. Unicode domain names must be expressed in Punycode format.
  final pulumi.Input<String?>? domainName,

  /// The list of domain notices that you acknowledge. Possible value is HSTS_PRELOADED
  final pulumi.Input<List<String>?>? domainNotices,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Output only. Time at which the automation was updated.
  final pulumi.Input<String?>? expireTime,

  /// Output only. The set of issues with the Registration that require attention.
  final pulumi.Input<List<String>?>? issues,

  /// Set of labels associated with the Registration.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// Settings for management of the Registration, including renewal, billing, and transfer
  /// Structure is documented below.
  final pulumi.Input<RegistrationManagementSettings?>? managementSettings,

  /// Output only. Name of the Registration resource, in the format projects/*/locations/*/registrations/&lt;domain_name&gt;.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Output only. The reason the domain registration failed. Only set for domains in REGISTRATION_FAILED state.
  final pulumi.Input<String?>? registerFailureReason,

  /// Output only. The current state of the Registration.
  final pulumi.Input<String?>? state,

  /// Output only. Set of options for the contactSettings.privacy field that this Registration supports.
  final pulumi.Input<List<String>?>? supportedPrivacies,

  /// Required. Yearly price to register or renew the domain. The value that should be put here can be obtained from
  /// registrations.retrieveRegisterParameters or registrations.searchDomains calls.
  /// Structure is documented below.
  final pulumi.Input<RegistrationYearlyPrice?>? yearlyPrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactNotices': ?contactNotices,
      'contactSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationContactSettings,
            Map<String, dynamic>
          >(contactSettings, (value) => value.toMap()),
      'createTime': ?createTime,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationDnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'domainName': ?domainName,
      'domainNotices': ?domainNotices,
      'effectiveLabels': ?effectiveLabels,
      'expireTime': ?expireTime,
      'issues': ?issues,
      'labels': ?labels,
      'location': ?location,
      'managementSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationManagementSettings,
            Map<String, dynamic>
          >(managementSettings, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'registerFailureReason': ?registerFailureReason,
      'state': ?state,
      'supportedPrivacies': ?supportedPrivacies,
      'yearlyPrice':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationYearlyPrice,
            Map<String, dynamic>
          >(yearlyPrice, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactNotices: pulumi.decodeOptionalInput(
        map['contactNotices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contactSettings: pulumi.decodeOptionalObjectInput(
        map['contactSettings'],
        RegistrationContactSettings.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        RegistrationDnsSettings.fromMap,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainNotices: pulumi.decodeOptionalInput(
        map['domainNotices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      issues: pulumi.decodeOptionalInput(
        map['issues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
        RegistrationManagementSettings.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      registerFailureReason: pulumi.decodeOptionalInput(
        map['registerFailureReason'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      supportedPrivacies: pulumi.decodeOptionalInput(
        map['supportedPrivacies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      yearlyPrice: pulumi.decodeOptionalObjectInput(
        map['yearlyPrice'],
        RegistrationYearlyPrice.fromMap,
      ),
    );
  }
}
