// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'product_feature.dart';

/// {@template pulumi_hybridcompute_license_profile_args_doc}
/// The set of arguments for LicenseProfile.
/// {@endtemplate}
/// {@macro pulumi_hybridcompute_license_profile_args_doc}
class const LicenseProfileArgs({
  /// The resource id of the license.
  final pulumi.Input<String?>? assignedLicense,

  /// The name of the license profile.
  final pulumi.Input<String?>? licenseProfileName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the hybrid machine.
  required final pulumi.Input<String> machineName,

  /// The list of product features.
  final pulumi.Input<List<ProductFeature>?>? productFeatures,

  /// Indicates the product type of the license.
  final pulumi.Input<dynamic>? productType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies if this machine is licensed as part of a Software Assurance agreement.
  final pulumi.Input<bool?>? softwareAssuranceCustomer,

  /// Indicates the subscription status of the product.
  final pulumi.Input<dynamic>? subscriptionStatus,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedLicense': ?assignedLicense,
      'licenseProfileName': ?licenseProfileName,
      'location': ?location,
      'machineName': machineName,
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
      'resourceGroupName': resourceGroupName,
      'softwareAssuranceCustomer': ?softwareAssuranceCustomer,
      'subscriptionStatus': ?subscriptionStatus,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedLicense: pulumi.decodeOptionalInput(
        map['assignedLicense'],
        pulumi.decodeString,
      ),
      licenseProfileName: pulumi.decodeOptionalInput(
        map['licenseProfileName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      productFeatures: pulumi.decodeOptionalInput(
        map['productFeatures'],
        (value) => pulumi.decodeObjectList(value, ProductFeature.fromMap),
      ),
      productType: pulumi.decodeOptionalInput(
        map['productType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      softwareAssuranceCustomer: pulumi.decodeOptionalInput(
        map['softwareAssuranceCustomer'],
        pulumi.decodeBool,
      ),
      subscriptionStatus: pulumi.decodeOptionalInput(
        map['subscriptionStatus'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
