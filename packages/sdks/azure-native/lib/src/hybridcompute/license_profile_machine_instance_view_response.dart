// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'license_profile_machine_instance_view_esu_properties_response.dart';
import 'product_feature_response.dart';

/// License Profile Instance View in Machine Properties.
class const LicenseProfileMachineInstanceViewResponse({
  /// The timestamp in UTC when the billing ends.
  required final pulumi.Input<String> billingEndDate,

  /// The timestamp in UTC when the billing starts.
  required final pulumi.Input<String> billingStartDate,

  /// The timestamp in UTC when the user disenrolled the feature.
  required final pulumi.Input<String> disenrollmentDate,

  /// The timestamp in UTC when the user enrolls the feature.
  required final pulumi.Input<String> enrollmentDate,

  /// The errors that were encountered during the feature enrollment or disenrollment.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// Properties for the Machine ESU profile.
  final pulumi.Input<LicenseProfileMachineInstanceViewEsuPropertiesResponse?>?
  esuProfile,

  /// Indicates the license channel.
  required final pulumi.Input<String> licenseChannel,

  /// Indicates the license status of the OS.
  required final pulumi.Input<String> licenseStatus,

  /// The list of product features.
  final pulumi.Input<List<ProductFeatureResponse>?>? productFeatures,

  /// Indicates the product type of the license.
  final pulumi.Input<String?>? productType,

  /// Specifies if this machine is licensed as part of a Software Assurance agreement.
  final pulumi.Input<bool?>? softwareAssuranceCustomer,

  /// Indicates the subscription status of the product.
  final pulumi.Input<String?>? subscriptionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingEndDate': billingEndDate,
      'billingStartDate': billingStartDate,
      'disenrollmentDate': disenrollmentDate,
      'enrollmentDate': enrollmentDate,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'esuProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseProfileMachineInstanceViewEsuPropertiesResponse,
            Map<String, dynamic>
          >(esuProfile, (value) => value.toMap()),
      'licenseChannel': licenseChannel,
      'licenseStatus': licenseStatus,
      'productFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProductFeatureResponse>,
            List<Map<String, dynamic>>
          >(
            productFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  ProductFeatureResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productType': ?productType,
      'softwareAssuranceCustomer': ?softwareAssuranceCustomer,
      'subscriptionStatus': ?subscriptionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingEndDate: pulumi.decodeInput(
        map['billingEndDate'],
        pulumi.decodeString,
      ),
      billingStartDate: pulumi.decodeInput(
        map['billingStartDate'],
        pulumi.decodeString,
      ),
      disenrollmentDate: pulumi.decodeInput(
        map['disenrollmentDate'],
        pulumi.decodeString,
      ),
      enrollmentDate: pulumi.decodeInput(
        map['enrollmentDate'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      esuProfile: pulumi.decodeOptionalObjectInput(
        map['esuProfile'],
        LicenseProfileMachineInstanceViewEsuPropertiesResponse.fromMap,
      ),
      licenseChannel: pulumi.decodeInput(
        map['licenseChannel'],
        pulumi.decodeString,
      ),
      licenseStatus: pulumi.decodeInput(
        map['licenseStatus'],
        pulumi.decodeString,
      ),
      productFeatures: pulumi.decodeOptionalInput(
        map['productFeatures'],
        (value) =>
            pulumi.decodeObjectList(value, ProductFeatureResponse.fromMap),
      ),
      productType: pulumi.decodeOptionalInput(
        map['productType'],
        pulumi.decodeString,
      ),
      softwareAssuranceCustomer: pulumi.decodeOptionalInput(
        map['softwareAssuranceCustomer'],
        pulumi.decodeBool,
      ),
      subscriptionStatus: pulumi.decodeOptionalInput(
        map['subscriptionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
