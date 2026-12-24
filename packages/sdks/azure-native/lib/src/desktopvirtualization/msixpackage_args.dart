// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'msix_package_applications.dart';
import 'msix_package_dependencies.dart';

/// {@template pulumi_desktopvirtualization_msixpackage_args_doc}
/// The set of arguments for MSIXPackage.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_msixpackage_args_doc}
class const MSIXPackageArgs({
  /// User friendly Name to be displayed in the portal.
  final pulumi.Input<String?>? displayName,

  /// The name of the host pool within the specified resource group
  required final pulumi.Input<String> hostPoolName,

  /// VHD/CIM image path on Network Share.
  final pulumi.Input<String?>? imagePath,

  /// Make this version of the package the active one across the hostpool.
  final pulumi.Input<bool?>? isActive,

  /// Specifies how to register Package in feed.
  final pulumi.Input<bool?>? isRegularRegistration,

  /// Date Package was last updated, found in the appxmanifest.xml.
  final pulumi.Input<String?>? lastUpdated,

  /// The version specific package full name of the MSIX package within specified hostpool
  final pulumi.Input<String?>? msixPackageFullName,

  /// List of package applications.
  final pulumi.Input<List<MsixPackageApplications>?>? packageApplications,

  /// List of package dependencies.
  final pulumi.Input<List<MsixPackageDependencies>?>? packageDependencies,

  /// Package Family Name from appxmanifest.xml. Contains Package Name and Publisher name.
  final pulumi.Input<String?>? packageFamilyName,

  /// Package Name from appxmanifest.xml.
  final pulumi.Input<String?>? packageName,

  /// Relative Path to the package inside the image.
  final pulumi.Input<String?>? packageRelativePath,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Package version found in the appxmanifest.xml.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'hostPoolName': hostPoolName,
      'imagePath': ?imagePath,
      'isActive': ?isActive,
      'isRegularRegistration': ?isRegularRegistration,
      'lastUpdated': ?lastUpdated,
      'msixPackageFullName': ?msixPackageFullName,
      'packageApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<MsixPackageApplications>,
            List<Map<String, dynamic>>
          >(
            packageApplications,
            (value) =>
                pulumi.Input.encodeList<
                  MsixPackageApplications,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'packageDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<MsixPackageDependencies>,
            List<Map<String, dynamic>>
          >(
            packageDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  MsixPackageDependencies,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'packageFamilyName': ?packageFamilyName,
      'packageName': ?packageName,
      'packageRelativePath': ?packageRelativePath,
      'resourceGroupName': resourceGroupName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hostPoolName: pulumi.decodeInput(
        map['hostPoolName'],
        pulumi.decodeString,
      ),
      imagePath: pulumi.decodeOptionalInput(
        map['imagePath'],
        pulumi.decodeString,
      ),
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      isRegularRegistration: pulumi.decodeOptionalInput(
        map['isRegularRegistration'],
        pulumi.decodeBool,
      ),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      msixPackageFullName: pulumi.decodeOptionalInput(
        map['msixPackageFullName'],
        pulumi.decodeString,
      ),
      packageApplications: pulumi.decodeOptionalInput(
        map['packageApplications'],
        (value) =>
            pulumi.decodeObjectList(value, MsixPackageApplications.fromMap),
      ),
      packageDependencies: pulumi.decodeOptionalInput(
        map['packageDependencies'],
        (value) =>
            pulumi.decodeObjectList(value, MsixPackageDependencies.fromMap),
      ),
      packageFamilyName: pulumi.decodeOptionalInput(
        map['packageFamilyName'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      packageRelativePath: pulumi.decodeOptionalInput(
        map['packageRelativePath'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
