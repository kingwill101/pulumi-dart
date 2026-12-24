// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_response.dart';

/// A detail for a distro and package affected by this vulnerability and its associated fix (if one is available).
class const DetailResponse({
  /// The [CPE URI](https://cpe.mitre.org/specification/) this vulnerability affects.
  required final pulumi.Input<String> affectedCpeUri,

  /// The package this vulnerability affects.
  required final pulumi.Input<String> affectedPackage,

  /// The version number at the end of an interval in which this vulnerability exists. A vulnerability can affect a package between version numbers that are disjoint sets of intervals (example: [1.0.0-1.1.0], [2.4.6-2.4.8] and [4.5.6-4.6.8]) each of which will be represented in its own Detail. If a specific affected version is provided by a vulnerability database, affected_version_start and affected_version_end will be the same in that Detail.
  required final pulumi.Input<VersionResponse> affectedVersionEnd,

  /// The version number at the start of an interval in which this vulnerability exists. A vulnerability can affect a package between version numbers that are disjoint sets of intervals (example: [1.0.0-1.1.0], [2.4.6-2.4.8] and [4.5.6-4.6.8]) each of which will be represented in its own Detail. If a specific affected version is provided by a vulnerability database, affected_version_start and affected_version_end will be the same in that Detail.
  required final pulumi.Input<VersionResponse> affectedVersionStart,

  /// A vendor-specific description of this vulnerability.
  required final pulumi.Input<String> description,

  /// The distro recommended [CPE URI](https://cpe.mitre.org/specification/) to update to that contains a fix for this vulnerability. It is possible for this to be different from the affected_cpe_uri.
  required final pulumi.Input<String> fixedCpeUri,

  /// The distro recommended package to update to that contains a fix for this vulnerability. It is possible for this to be different from the affected_package.
  required final pulumi.Input<String> fixedPackage,

  /// The distro recommended version to update to that contains a fix for this vulnerability. Setting this to VersionKind.MAXIMUM means no such version is yet available.
  required final pulumi.Input<VersionResponse> fixedVersion,

  /// Whether this detail is obsolete. Occurrences are expected not to point to obsolete details.
  required final pulumi.Input<bool> isObsolete,

  /// The type of package; whether native or non native (e.g., ruby gems, node.js packages, etc.).
  required final pulumi.Input<String> packageType,

  /// The distro assigned severity of this vulnerability.
  required final pulumi.Input<String> severityName,

  /// The source from which the information in this Detail was obtained.
  required final pulumi.Input<String> source,

  /// The time this information was last changed at the source. This is an upstream timestamp from the underlying information source - e.g. Ubuntu security tracker.
  required final pulumi.Input<String> sourceUpdateTime,

  /// The name of the vendor of the product.
  required final pulumi.Input<String> vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedCpeUri': affectedCpeUri,
      'affectedPackage': affectedPackage,
      'affectedVersionEnd':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            affectedVersionEnd,
            (value) => value.toMap(),
          ),
      'affectedVersionStart':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            affectedVersionStart,
            (value) => value.toMap(),
          ),
      'description': description,
      'fixedCpeUri': fixedCpeUri,
      'fixedPackage': fixedPackage,
      'fixedVersion':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            fixedVersion,
            (value) => value.toMap(),
          ),
      'isObsolete': isObsolete,
      'packageType': packageType,
      'severityName': severityName,
      'source': source,
      'sourceUpdateTime': sourceUpdateTime,
      'vendor': vendor,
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
      affectedVersionEnd: pulumi.decodeObjectInput(
        map['affectedVersionEnd'],
        VersionResponse.fromMap,
      ),
      affectedVersionStart: pulumi.decodeObjectInput(
        map['affectedVersionStart'],
        VersionResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      fixedCpeUri: pulumi.decodeInput(map['fixedCpeUri'], pulumi.decodeString),
      fixedPackage: pulumi.decodeInput(
        map['fixedPackage'],
        pulumi.decodeString,
      ),
      fixedVersion: pulumi.decodeObjectInput(
        map['fixedVersion'],
        VersionResponse.fromMap,
      ),
      isObsolete: pulumi.decodeInput(map['isObsolete'], pulumi.decodeBool),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      severityName: pulumi.decodeInput(
        map['severityName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      sourceUpdateTime: pulumi.decodeInput(
        map['sourceUpdateTime'],
        pulumi.decodeString,
      ),
      vendor: pulumi.decodeInput(map['vendor'], pulumi.decodeString),
    );
  }
}
