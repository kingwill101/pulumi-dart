// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'first_party_app_definition_response.dart';
import 'gallery_app_definition_response.dart';
import 'inplace_upgrade_osinfo_response.dart';
import 'intune_enrollment_metadata_response.dart';
import 'package_validation_result_response.dart';
import 'system_data_response.dart';
import 'target_osinfo_response.dart';
import 'test_response.dart';

/// Result data returned by getPackage.
class const GetPackageResult({
  /// Application name
  final String? applicationName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The file path of the package.
  final String? blobPath,

  /// The id of draft package. Used to create or update this package from a draft package.
  final String? draftPackageId,

  /// The list of first party applications to test along with user application.
  final List<FirstPartyAppDefinitionResponse>? firstPartyApps,

  /// The flighting ring for feature update.
  final String? flightingRing,

  /// The list of gallery apps to test along with user application.
  final List<GalleryAppDefinitionResponse>? galleryApps,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Specifies the baseline os and target os for inplace upgrade.
  final InplaceUpgradeOSInfoResponse? inplaceUpgradeOSPair,

  /// The metadata of Intune enrollment.
  final IntuneEnrollmentMetadataResponse? intuneEnrollmentMetadata,

  /// Flag showing that whether the package is enabled. It doesn't schedule test for package which is not enabled.
  final bool? isEnabled,

  /// The UTC timestamp when the package was last modified.
  final String? lastModifiedTime,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The status of the package.
  final String? packageStatus,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Specifies the target OSs of specific OS Update types.
  final List<TargetOSInfoResponse>? targetOSList,

  /// OOB, functional or flow driven. Mapped to the data in 'tests' property.
  final List<String>? testTypes,

  /// The detailed test information.
  final List<TestResponse>? tests,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The validation results. There's validation on package when it's created or updated.
  final List<PackageValidationResultResponse>? validationResults,

  /// Application version
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'azureApiVersion': ?azureApiVersion,
      'blobPath': ?blobPath,
      'draftPackageId': ?draftPackageId,
      'firstPartyApps': ?switch (firstPartyApps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FirstPartyAppDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'flightingRing': ?flightingRing,
      'galleryApps': ?switch (galleryApps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GalleryAppDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'inplaceUpgradeOSPair': ?inplaceUpgradeOSPair?.toMap(),
      'intuneEnrollmentMetadata': ?intuneEnrollmentMetadata?.toMap(),
      'isEnabled': ?isEnabled,
      'lastModifiedTime': ?lastModifiedTime,
      'location': ?location,
      'name': ?name,
      'packageStatus': ?packageStatus,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetOSList': ?switch (targetOSList) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TargetOSInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'testTypes': ?testTypes,
      'tests': ?switch (tests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TestResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
      'validationResults': ?switch (validationResults) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PackageValidationResultResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptional(
        map['applicationName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      blobPath: pulumi.decodeOptional(map['blobPath'], pulumi.decodeString),
      draftPackageId: pulumi.decodeOptional(
        map['draftPackageId'],
        pulumi.decodeString,
      ),
      firstPartyApps: pulumi.decodeOptional(
        map['firstPartyApps'],
        (value) => pulumi.decodeObjectList(
          value,
          FirstPartyAppDefinitionResponse.fromMap,
        ),
      ),
      flightingRing: pulumi.decodeOptional(
        map['flightingRing'],
        pulumi.decodeString,
      ),
      galleryApps: pulumi.decodeOptional(
        map['galleryApps'],
        (value) => pulumi.decodeObjectList(
          value,
          GalleryAppDefinitionResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inplaceUpgradeOSPair: pulumi.decodeNullableObject(
        map['inplaceUpgradeOSPair'],
        InplaceUpgradeOSInfoResponse.fromMap,
      ),
      intuneEnrollmentMetadata: pulumi.decodeNullableObject(
        map['intuneEnrollmentMetadata'],
        IntuneEnrollmentMetadataResponse.fromMap,
      ),
      isEnabled: pulumi.decodeOptional(map['isEnabled'], pulumi.decodeBool),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageStatus: pulumi.decodeOptional(
        map['packageStatus'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
      targetOSList: pulumi.decodeOptional(
        map['targetOSList'],
        (value) => pulumi.decodeObjectList(value, TargetOSInfoResponse.fromMap),
      ),
      testTypes: pulumi.decodeOptional(
        map['testTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tests: pulumi.decodeOptional(
        map['tests'],
        (value) => pulumi.decodeObjectList(value, TestResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationResults: pulumi.decodeOptional(
        map['validationResults'],
        (value) => pulumi.decodeObjectList(
          value,
          PackageValidationResultResponse.fromMap,
        ),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
