// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'msix_package_applications_response.dart';
import 'msix_package_dependencies_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMSIXPackage.
class const GetMSIXPackageResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// User friendly Name to be displayed in the portal.
  final String? displayName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// VHD/CIM image path on Network Share.
  final String? imagePath,

  /// Make this version of the package the active one across the hostpool.
  final bool? isActive,

  /// Specifies how to register Package in feed.
  final bool? isRegularRegistration,

  /// Date Package was last updated, found in the appxmanifest.xml.
  final String? lastUpdated,

  /// The name of the resource
  final String? name,

  /// List of package applications.
  final List<MsixPackageApplicationsResponse>? packageApplications,

  /// List of package dependencies.
  final List<MsixPackageDependenciesResponse>? packageDependencies,

  /// Package Family Name from appxmanifest.xml. Contains Package Name and Publisher name.
  final String? packageFamilyName,

  /// Package Name from appxmanifest.xml.
  final String? packageName,

  /// Relative Path to the package inside the image.
  final String? packageRelativePath,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Package version found in the appxmanifest.xml.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'id': ?id,
      'imagePath': ?imagePath,
      'isActive': ?isActive,
      'isRegularRegistration': ?isRegularRegistration,
      'lastUpdated': ?lastUpdated,
      'name': ?name,
      'packageApplications': ?switch (packageApplications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MsixPackageApplicationsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'packageDependencies': ?switch (packageDependencies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MsixPackageDependenciesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'packageFamilyName': ?packageFamilyName,
      'packageName': ?packageName,
      'packageRelativePath': ?packageRelativePath,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imagePath: pulumi.decodeOptional(map['imagePath'], pulumi.decodeString),
      isActive: pulumi.decodeOptional(map['isActive'], pulumi.decodeBool),
      isRegularRegistration: pulumi.decodeOptional(
        map['isRegularRegistration'],
        pulumi.decodeBool,
      ),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageApplications: pulumi.decodeOptional(
        map['packageApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          MsixPackageApplicationsResponse.fromMap,
        ),
      ),
      packageDependencies: pulumi.decodeOptional(
        map['packageDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          MsixPackageDependenciesResponse.fromMap,
        ),
      ),
      packageFamilyName: pulumi.decodeOptional(
        map['packageFamilyName'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptional(
        map['packageName'],
        pulumi.decodeString,
      ),
      packageRelativePath: pulumi.decodeOptional(
        map['packageRelativePath'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
