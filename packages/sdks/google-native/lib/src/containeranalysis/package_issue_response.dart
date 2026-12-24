// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1_file_location_response.dart';
import 'version_response.dart';

/// A detail for a distro and package this vulnerability occurrence was found in and its associated fix (if one is available).
class const PackageIssueResponse({
  /// The [CPE URI](https://cpe.mitre.org/specification/) this vulnerability was found in.
  required final pulumi.Input<String> affectedCpeUri,

  /// The package this vulnerability was found in.
  required final pulumi.Input<String> affectedPackage,

  /// The version of the package that is installed on the resource affected by this vulnerability.
  required final pulumi.Input<VersionResponse> affectedVersion,

  /// The distro or language system assigned severity for this vulnerability when that is available and note provider assigned severity when it is not available.
  required final pulumi.Input<String> effectiveSeverity,

  /// The location at which this package was found.
  required final pulumi.Input<List<GrafeasV1FileLocationResponse>> fileLocation,

  /// Whether a fix is available for this package.
  required final pulumi.Input<bool> fixAvailable,

  /// The [CPE URI](https://cpe.mitre.org/specification/) this vulnerability was fixed in. It is possible for this to be different from the affected_cpe_uri.
  required final pulumi.Input<String> fixedCpeUri,

  /// The package this vulnerability was fixed in. It is possible for this to be different from the affected_package.
  required final pulumi.Input<String> fixedPackage,

  /// The version of the package this vulnerability was fixed in. Setting this to VersionKind.MAXIMUM means no fix is yet available.
  required final pulumi.Input<VersionResponse> fixedVersion,

  /// The type of package (e.g. OS, MAVEN, GO).
  required final pulumi.Input<String> packageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedCpeUri': affectedCpeUri,
      'affectedPackage': affectedPackage,
      'affectedVersion':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            affectedVersion,
            (value) => value.toMap(),
          ),
      'effectiveSeverity': effectiveSeverity,
      'fileLocation':
          pulumi.Input.mapInputValue<
            List<GrafeasV1FileLocationResponse>,
            List<Map<String, dynamic>>
          >(
            fileLocation,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1FileLocationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fixAvailable': fixAvailable,
      'fixedCpeUri': fixedCpeUri,
      'fixedPackage': fixedPackage,
      'fixedVersion':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            fixedVersion,
            (value) => value.toMap(),
          ),
      'packageType': packageType,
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
        VersionResponse.fromMap,
      ),
      effectiveSeverity: pulumi.decodeInput(
        map['effectiveSeverity'],
        pulumi.decodeString,
      ),
      fileLocation: pulumi.decodeInput(
        map['fileLocation'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1FileLocationResponse.fromMap,
        ),
      ),
      fixAvailable: pulumi.decodeInput(map['fixAvailable'], pulumi.decodeBool),
      fixedCpeUri: pulumi.decodeInput(map['fixedCpeUri'], pulumi.decodeString),
      fixedPackage: pulumi.decodeInput(
        map['fixedPackage'],
        pulumi.decodeString,
      ),
      fixedVersion: pulumi.decodeObjectInput(
        map['fixedVersion'],
        VersionResponse.fromMap,
      ),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
    );
  }
}
