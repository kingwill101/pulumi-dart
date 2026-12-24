// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1_file_location.dart';
import 'version.dart';

/// A detail for a distro and package this vulnerability occurrence was found in and its associated fix (if one is available).
class const PackageIssue({
  /// The [CPE URI](https://cpe.mitre.org/specification/) this vulnerability was found in.
  required final pulumi.Input<String> affectedCpeUri,

  /// The package this vulnerability was found in.
  required final pulumi.Input<String> affectedPackage,

  /// The version of the package that is installed on the resource affected by this vulnerability.
  required final pulumi.Input<Version> affectedVersion,

  /// The location at which this package was found.
  final pulumi.Input<List<GrafeasV1FileLocation>?>? fileLocation,

  /// The [CPE URI](https://cpe.mitre.org/specification/) this vulnerability was fixed in. It is possible for this to be different from the affected_cpe_uri.
  final pulumi.Input<String?>? fixedCpeUri,

  /// The package this vulnerability was fixed in. It is possible for this to be different from the affected_package.
  final pulumi.Input<String?>? fixedPackage,

  /// The version of the package this vulnerability was fixed in. Setting this to VersionKind.MAXIMUM means no fix is yet available.
  required final pulumi.Input<Version> fixedVersion,

  /// The type of package (e.g. OS, MAVEN, GO).
  final pulumi.Input<String?>? packageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedCpeUri': affectedCpeUri,
      'affectedPackage': affectedPackage,
      'affectedVersion':
          pulumi.Input.mapInputValue<Version, Map<String, dynamic>>(
            affectedVersion,
            (value) => value.toMap(),
          ),
      'fileLocation':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrafeasV1FileLocation>,
            List<Map<String, dynamic>>
          >(
            fileLocation,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1FileLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fixedCpeUri': ?fixedCpeUri,
      'fixedPackage': ?fixedPackage,
      'fixedVersion': pulumi.Input.mapInputValue<Version, Map<String, dynamic>>(
        fixedVersion,
        (value) => value.toMap(),
      ),
      'packageType': ?packageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affectedCpeUri: pulumi.decodeInput(
        map['affectedCpeUri'],
        pulumi.decodeString,
      ),
      affectedPackage: pulumi.decodeInput(
        map['affectedPackage'],
        pulumi.decodeString,
      ),
      affectedVersion: pulumi.decodeObjectInput(
        map['affectedVersion'],
        Version.fromMap,
      ),
      fileLocation: pulumi.decodeOptionalInput(
        map['fileLocation'],
        (value) =>
            pulumi.decodeObjectList(value, GrafeasV1FileLocation.fromMap),
      ),
      fixedCpeUri: pulumi.decodeOptionalInput(
        map['fixedCpeUri'],
        pulumi.decodeString,
      ),
      fixedPackage: pulumi.decodeOptionalInput(
        map['fixedPackage'],
        pulumi.decodeString,
      ),
      fixedVersion: pulumi.decodeObjectInput(
        map['fixedVersion'],
        Version.fromMap,
      ),
      packageType: pulumi.decodeOptionalInput(
        map['packageType'],
        pulumi.decodeString,
      ),
    );
  }
}
