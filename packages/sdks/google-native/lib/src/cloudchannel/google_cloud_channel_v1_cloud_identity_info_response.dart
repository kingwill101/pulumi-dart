// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_edu_data_response.dart';

/// Cloud Identity information for the Cloud Channel Customer.
class const GoogleCloudChannelV1CloudIdentityInfoResponse({
  /// URI of Customer's Admin console dashboard.
  required final pulumi.Input<String> adminConsoleUri,

  /// The alternate email.
  required final pulumi.Input<String> alternateEmail,

  /// CustomerType indicates verification type needed for using services.
  required final pulumi.Input<String> customerType,

  /// Edu information about the customer.
  required final pulumi.Input<GoogleCloudChannelV1EduDataResponse> eduData,

  /// Whether the domain is verified. This field is not returned for a Customer's cloud_identity_info resource. Partners can use the domains.get() method of the Workspace SDK's Directory API, or listen to the PRIMARY_DOMAIN_VERIFIED Pub/Sub event in to track domain verification of their resolve Workspace customers.
  required final pulumi.Input<bool> isDomainVerified,

  /// Language code.
  required final pulumi.Input<String> languageCode,

  /// Phone number associated with the Cloud Identity.
  required final pulumi.Input<String> phoneNumber,

  /// The primary domain name.
  required final pulumi.Input<String> primaryDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminConsoleUri': adminConsoleUri,
      'alternateEmail': alternateEmail,
      'customerType': customerType,
      'eduData':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1EduDataResponse,
            Map<String, dynamic>
          >(eduData, (value) => value.toMap()),
      'isDomainVerified': isDomainVerified,
      'languageCode': languageCode,
      'phoneNumber': phoneNumber,
      'primaryDomain': primaryDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminConsoleUri: pulumi.decodeInput(
        map['adminConsoleUri'],
        pulumi.decodeString,
      ),
      alternateEmail: pulumi.decodeInput(
        map['alternateEmail'],
        pulumi.decodeString,
      ),
      customerType: pulumi.decodeInput(
        map['customerType'],
        pulumi.decodeString,
      ),
      eduData: pulumi.decodeObjectInput(
        map['eduData'],
        GoogleCloudChannelV1EduDataResponse.fromMap,
      ),
      isDomainVerified: pulumi.decodeInput(
        map['isDomainVerified'],
        pulumi.decodeBool,
      ),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
      primaryDomain: pulumi.decodeInput(
        map['primaryDomain'],
        pulumi.decodeString,
      ),
    );
  }
}
