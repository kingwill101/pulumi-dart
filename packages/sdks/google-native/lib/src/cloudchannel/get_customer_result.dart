// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_cloud_identity_info_response.dart';
import 'google_cloud_channel_v1_contact_info_response.dart';
import 'google_type_postal_address_response.dart';

/// Result data returned by getCustomer.
class const GetCustomerResult({
  /// Secondary contact email. You need to provide an alternate email to create different domains if a primary contact email already exists. Users will receive a notification with credentials when you create an admin.google.com account. Secondary emails are also recovery email addresses. Alternate emails are optional when you create Team customers.
  final String? alternateEmail,

  /// Cloud Identity ID of the customer's channel partner. Populated only if a channel partner exists for this customer.
  final String? channelPartnerId,

  /// The customer's Cloud Identity ID if the customer has a Cloud Identity resource.
  final String? cloudIdentityId,

  /// Cloud Identity information for the customer. Populated only if a Cloud Identity account exists for this customer.
  final GoogleCloudChannelV1CloudIdentityInfoResponse? cloudIdentityInfo,

  /// Optional. External CRM ID for the customer. Populated only if a CRM ID exists for this customer.
  final String? correlationId,

  /// Time when the customer was created.
  final String? createTime,

  /// The customer's primary domain. Must match the primary contact email's domain.
  final String? domain,

  /// Optional. The BCP-47 language code, such as "en-US" or "sr-Latn". For more information, see https://www.unicode.org/reports/tr35/#Unicode_locale_identifier.
  final String? languageCode,

  /// Resource name of the customer. Format: accounts/{account_id}/customers/{customer_id}
  final String? name,

  /// Name of the organization that the customer entity represents.
  final String? orgDisplayName,

  /// The organization address for the customer. To enforce US laws and embargoes, we require a region, postal code, and address lines. You must provide valid addresses for every customer. To set the customer's language, use the Customer-level language code.
  final GoogleTypePostalAddressResponse? orgPostalAddress,

  /// Primary contact info.
  final GoogleCloudChannelV1ContactInfoResponse? primaryContactInfo,

  /// Time when the customer was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternateEmail': ?alternateEmail,
      'channelPartnerId': ?channelPartnerId,
      'cloudIdentityId': ?cloudIdentityId,
      'cloudIdentityInfo': ?cloudIdentityInfo?.toMap(),
      'correlationId': ?correlationId,
      'createTime': ?createTime,
      'domain': ?domain,
      'languageCode': ?languageCode,
      'name': ?name,
      'orgDisplayName': ?orgDisplayName,
      'orgPostalAddress': ?orgPostalAddress?.toMap(),
      'primaryContactInfo': ?primaryContactInfo?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternateEmail: pulumi.decodeOptional(
        map['alternateEmail'],
        pulumi.decodeString,
      ),
      channelPartnerId: pulumi.decodeOptional(
        map['channelPartnerId'],
        pulumi.decodeString,
      ),
      cloudIdentityId: pulumi.decodeOptional(
        map['cloudIdentityId'],
        pulumi.decodeString,
      ),
      cloudIdentityInfo: pulumi.decodeNullableObject(
        map['cloudIdentityInfo'],
        GoogleCloudChannelV1CloudIdentityInfoResponse.fromMap,
      ),
      correlationId: pulumi.decodeOptional(
        map['correlationId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orgDisplayName: pulumi.decodeOptional(
        map['orgDisplayName'],
        pulumi.decodeString,
      ),
      orgPostalAddress: pulumi.decodeNullableObject(
        map['orgPostalAddress'],
        GoogleTypePostalAddressResponse.fromMap,
      ),
      primaryContactInfo: pulumi.decodeNullableObject(
        map['primaryContactInfo'],
        GoogleCloudChannelV1ContactInfoResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
