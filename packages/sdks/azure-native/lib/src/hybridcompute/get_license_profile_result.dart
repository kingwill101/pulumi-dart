// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'esu_key_response.dart';
import 'product_feature_response.dart';
import 'system_data_response.dart';

/// Result data returned by getLicenseProfile.
class const GetLicenseProfileResult({
  /// The resource id of the license.
  final String? assignedLicense,

  /// The guid id of the license.
  final String? assignedLicenseImmutableId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The timestamp in UTC when the billing ends.
  final String? billingEndDate,

  /// The timestamp in UTC when the billing starts.
  final String? billingStartDate,

  /// The timestamp in UTC when the user disenrolled the feature.
  final String? disenrollmentDate,

  /// The timestamp in UTC when the user enrolls the feature.
  final String? enrollmentDate,

  /// The errors that were encountered during the feature enrollment or disenrollment.
  final ErrorDetailResponse? error,

  /// Indicates the eligibility state of Esu.
  final String? esuEligibility,

  /// Indicates whether there is an ESU Key currently active for the machine.
  final String? esuKeyState,

  /// The list of ESU keys.
  final List<EsuKeyResponse>? esuKeys,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The list of product features.
  final List<ProductFeatureResponse>? productFeatures,

  /// Indicates the product type of the license.
  final String? productType,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The type of the Esu servers.
  final String? serverType,

  /// Specifies if this machine is licensed as part of a Software Assurance agreement.
  final bool? softwareAssuranceCustomer,

  /// Indicates the subscription status of the product.
  final String? subscriptionStatus,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedLicense': ?assignedLicense,
      'assignedLicenseImmutableId': ?assignedLicenseImmutableId,
      'azureApiVersion': ?azureApiVersion,
      'billingEndDate': ?billingEndDate,
      'billingStartDate': ?billingStartDate,
      'disenrollmentDate': ?disenrollmentDate,
      'enrollmentDate': ?enrollmentDate,
      'error': ?error?.toMap(),
      'esuEligibility': ?esuEligibility,
      'esuKeyState': ?esuKeyState,
      'esuKeys': ?switch (esuKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EsuKeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'productFeatures': ?switch (productFeatures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ProductFeatureResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'productType': ?productType,
      'provisioningState': ?provisioningState,
      'serverType': ?serverType,
      'softwareAssuranceCustomer': ?softwareAssuranceCustomer,
      'subscriptionStatus': ?subscriptionStatus,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedLicense: pulumi.decodeOptional(
        map['assignedLicense'],
        pulumi.decodeString,
      ),
      assignedLicenseImmutableId: pulumi.decodeOptional(
        map['assignedLicenseImmutableId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingEndDate: pulumi.decodeOptional(
        map['billingEndDate'],
        pulumi.decodeString,
      ),
      billingStartDate: pulumi.decodeOptional(
        map['billingStartDate'],
        pulumi.decodeString,
      ),
      disenrollmentDate: pulumi.decodeOptional(
        map['disenrollmentDate'],
        pulumi.decodeString,
      ),
      enrollmentDate: pulumi.decodeOptional(
        map['enrollmentDate'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      esuEligibility: pulumi.decodeOptional(
        map['esuEligibility'],
        pulumi.decodeString,
      ),
      esuKeyState: pulumi.decodeOptional(
        map['esuKeyState'],
        pulumi.decodeString,
      ),
      esuKeys: pulumi.decodeOptional(
        map['esuKeys'],
        (value) => pulumi.decodeObjectList(value, EsuKeyResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      productFeatures: pulumi.decodeOptional(
        map['productFeatures'],
        (value) =>
            pulumi.decodeObjectList(value, ProductFeatureResponse.fromMap),
      ),
      productType: pulumi.decodeOptional(
        map['productType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serverType: pulumi.decodeOptional(map['serverType'], pulumi.decodeString),
      softwareAssuranceCustomer: pulumi.decodeOptional(
        map['softwareAssuranceCustomer'],
        pulumi.decodeBool,
      ),
      subscriptionStatus: pulumi.decodeOptional(
        map['subscriptionStatus'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
