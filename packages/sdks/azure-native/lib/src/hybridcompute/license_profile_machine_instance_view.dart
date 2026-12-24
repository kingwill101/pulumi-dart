// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_profile_machine_instance_view_esu_properties.dart';
import 'product_feature.dart';

/// License Profile Instance View in Machine Properties.
class const LicenseProfileMachineInstanceView({
  /// Properties for the Machine ESU profile.
  final pulumi.Input<LicenseProfileMachineInstanceViewEsuProperties?>?
  esuProfile,

  /// The list of product features.
  final pulumi.Input<List<ProductFeature>?>? productFeatures,

  /// Indicates the product type of the license.
  final pulumi.Input<dynamic>? productType,

  /// Specifies if this machine is licensed as part of a Software Assurance agreement.
  final pulumi.Input<bool?>? softwareAssuranceCustomer,

  /// Indicates the subscription status of the product.
  final pulumi.Input<dynamic>? subscriptionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'esuProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseProfileMachineInstanceViewEsuProperties,
            Map<String, dynamic>
          >(esuProfile, (value) => value.toMap()),
      'productFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProductFeature>,
            List<Map<String, dynamic>>
          >(
            productFeatures,
            (value) =>
                pulumi.Input.encodeList<ProductFeature, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'productType': ?productType,
      'softwareAssuranceCustomer': ?softwareAssuranceCustomer,
      'subscriptionStatus': ?subscriptionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      esuProfile: pulumi.decodeOptionalObjectInput(
        map['esuProfile'],
        LicenseProfileMachineInstanceViewEsuProperties.fromMap,
      ),
      productFeatures: pulumi.decodeOptionalInput(
        map['productFeatures'],
        (value) => pulumi.decodeObjectList(value, ProductFeature.fromMap),
      ),
      productType: pulumi.decodeOptionalInput(
        map['productType'],
        (value) => value,
      ),
      softwareAssuranceCustomer: pulumi.decodeOptionalInput(
        map['softwareAssuranceCustomer'],
        pulumi.decodeBool,
      ),
      subscriptionStatus: pulumi.decodeOptionalInput(
        map['subscriptionStatus'],
        (value) => value,
      ),
    );
  }
}
