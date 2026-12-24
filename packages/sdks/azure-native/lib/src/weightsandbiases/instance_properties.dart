// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'liftr_base_marketplace_details.dart';
import 'liftr_base_single_sign_on_properties_v2.dart';
import 'liftr_base_user_details.dart';
import 'partner_properties.dart';

/// Properties specific to Instance
class const InstanceProperties({
  /// Marketplace details of the resource.
  required final pulumi.Input<LiftrBaseMarketplaceDetails> marketplace,

  /// partner properties
  final pulumi.Input<PartnerProperties?>? partnerProperties,

  /// Single sign-on properties
  final pulumi.Input<LiftrBaseSingleSignOnPropertiesV2?>?
  singleSignOnProperties,

  /// Details of the user.
  required final pulumi.Input<LiftrBaseUserDetails> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplace':
          pulumi.Input.mapInputValue<
            LiftrBaseMarketplaceDetails,
            Map<String, dynamic>
          >(marketplace, (value) => value.toMap()),
      'partnerProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PartnerProperties,
            Map<String, dynamic>
          >(partnerProperties, (value) => value.toMap()),
      'singleSignOnProperties':
          ?pulumi.Input.mapOptionalInputValue<
            LiftrBaseSingleSignOnPropertiesV2,
            Map<String, dynamic>
          >(singleSignOnProperties, (value) => value.toMap()),
      'user':
          pulumi.Input.mapInputValue<
            LiftrBaseUserDetails,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplace: pulumi.decodeObjectInput(
        map['marketplace'],
        LiftrBaseMarketplaceDetails.fromMap,
      ),
      partnerProperties: pulumi.decodeOptionalObjectInput(
        map['partnerProperties'],
        PartnerProperties.fromMap,
      ),
      singleSignOnProperties: pulumi.decodeOptionalObjectInput(
        map['singleSignOnProperties'],
        LiftrBaseSingleSignOnPropertiesV2.fromMap,
      ),
      user: pulumi.decodeObjectInput(map['user'], LiftrBaseUserDetails.fromMap),
    );
  }
}
