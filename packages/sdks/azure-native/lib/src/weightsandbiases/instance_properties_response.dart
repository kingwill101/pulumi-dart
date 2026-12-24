// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_details_response.dart';
import 'partner_properties_response.dart';
import 'single_sign_on_properties_v2_response.dart';
import 'user_details_response.dart';

/// Properties specific to Instance
class const InstancePropertiesResponse({
  /// Marketplace details of the resource.
  required final pulumi.Input<MarketplaceDetailsResponse> marketplace,

  /// partner properties
  final pulumi.Input<PartnerPropertiesResponse?>? partnerProperties,

  /// Provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// Single sign-on properties
  final pulumi.Input<SingleSignOnPropertiesV2Response?>? singleSignOnProperties,

  /// Details of the user.
  required final pulumi.Input<UserDetailsResponse> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplace':
          pulumi.Input.mapInputValue<
            MarketplaceDetailsResponse,
            Map<String, dynamic>
          >(marketplace, (value) => value.toMap()),
      'partnerProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PartnerPropertiesResponse,
            Map<String, dynamic>
          >(partnerProperties, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'singleSignOnProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SingleSignOnPropertiesV2Response,
            Map<String, dynamic>
          >(singleSignOnProperties, (value) => value.toMap()),
      'user':
          pulumi.Input.mapInputValue<UserDetailsResponse, Map<String, dynamic>>(
            user,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplace: pulumi.decodeObjectInput(
        map['marketplace'],
        MarketplaceDetailsResponse.fromMap,
      ),
      partnerProperties: pulumi.decodeOptionalObjectInput(
        map['partnerProperties'],
        PartnerPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      singleSignOnProperties: pulumi.decodeOptionalObjectInput(
        map['singleSignOnProperties'],
        SingleSignOnPropertiesV2Response.fromMap,
      ),
      user: pulumi.decodeObjectInput(map['user'], UserDetailsResponse.fromMap),
    );
  }
}
