// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'msix_package_applications.dart';
import 'msix_package_dependencies.dart';

/// Schema for Import Package Information properties.
class const AppAttachPackageInfoProperties({
  /// Date certificate expires, found in the appxmanifest.xml.
  final pulumi.Input<String?>? certificateExpiry,

  /// Certificate name found in the appxmanifest.xml.
  final pulumi.Input<String?>? certificateName,

  /// User friendly Name to be displayed in the portal.
  final pulumi.Input<String?>? displayName,

  /// VHD/CIM image path on Network Share.
  final pulumi.Input<String?>? imagePath,

  /// Make this version of the package the active one across the hostpool.
  final pulumi.Input<bool?>? isActive,

  /// Is package timestamped so it can ignore the certificate expiry date
  final pulumi.Input<dynamic>? isPackageTimestamped,

  /// Specifies how to register Package in feed.
  final pulumi.Input<bool?>? isRegularRegistration,

  /// Date Package was last updated, found in the appxmanifest.xml.
  final pulumi.Input<String?>? lastUpdated,

  /// Alias of App Attach Package. Assigned at import time
  final pulumi.Input<String?>? packageAlias,

  /// List of package applications.
  final pulumi.Input<List<MsixPackageApplications>?>? packageApplications,

  /// List of package dependencies.
  final pulumi.Input<List<MsixPackageDependencies>?>? packageDependencies,

  /// Package Family Name from appxmanifest.xml. Contains Package Name and Publisher name.
  final pulumi.Input<String?>? packageFamilyName,

  /// Package Full Name from appxmanifest.xml.
  final pulumi.Input<String?>? packageFullName,

  /// Package Name from appxmanifest.xml.
  final pulumi.Input<String?>? packageName,

  /// Relative Path to the package inside the image.
  final pulumi.Input<String?>? packageRelativePath,

  /// Package version found in the appxmanifest.xml.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateExpiry': ?certificateExpiry,
      'certificateName': ?certificateName,
      'displayName': ?displayName,
      'imagePath': ?imagePath,
      'isActive': ?isActive,
      'isPackageTimestamped': ?isPackageTimestamped,
      'isRegularRegistration': ?isRegularRegistration,
      'lastUpdated': ?lastUpdated,
      'packageAlias': ?packageAlias,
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
      'packageFullName': ?packageFullName,
      'packageName': ?packageName,
      'packageRelativePath': ?packageRelativePath,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateExpiry: pulumi.decodeOptionalInput(
        map['certificateExpiry'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      imagePath: pulumi.decodeOptionalInput(
        map['imagePath'],
        pulumi.decodeString,
      ),
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      isPackageTimestamped: pulumi.decodeOptionalInput(
        map['isPackageTimestamped'],
        (value) => value,
      ),
      isRegularRegistration: pulumi.decodeOptionalInput(
        map['isRegularRegistration'],
        pulumi.decodeBool,
      ),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      packageAlias: pulumi.decodeOptionalInput(
        map['packageAlias'],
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
      packageFullName: pulumi.decodeOptionalInput(
        map['packageFullName'],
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
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
