// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version.dart';

/// A detail for a distro and package affected by this vulnerability and its associated fix (if one is available).
class const Detail({
  /// The [CPE URI](https://cpe.mitre.org/specification/) this vulnerability affects.
  required final pulumi.Input<String> affectedCpeUri,

  /// The package this vulnerability affects.
  required final pulumi.Input<String> affectedPackage,

  /// The version number at the end of an interval in which this vulnerability exists. A vulnerability can affect a package between version numbers that are disjoint sets of intervals (example: [1.0.0-1.1.0], [2.4.6-2.4.8] and [4.5.6-4.6.8]) each of which will be represented in its own Detail. If a specific affected version is provided by a vulnerability database, affected_version_start and affected_version_end will be the same in that Detail.
  final pulumi.Input<Version?>? affectedVersionEnd,

  /// The version number at the start of an interval in which this vulnerability exists. A vulnerability can affect a package between version numbers that are disjoint sets of intervals (example: [1.0.0-1.1.0], [2.4.6-2.4.8] and [4.5.6-4.6.8]) each of which will be represented in its own Detail. If a specific affected version is provided by a vulnerability database, affected_version_start and affected_version_end will be the same in that Detail.
  final pulumi.Input<Version?>? affectedVersionStart,

  /// A vendor-specific description of this vulnerability.
  final pulumi.Input<String?>? description,

  /// The distro recommended [CPE URI](https://cpe.mitre.org/specification/) to update to that contains a fix for this vulnerability. It is possible for this to be different from the affected_cpe_uri.
  final pulumi.Input<String?>? fixedCpeUri,

  /// The distro recommended package to update to that contains a fix for this vulnerability. It is possible for this to be different from the affected_package.
  final pulumi.Input<String?>? fixedPackage,

  /// The distro recommended version to update to that contains a fix for this vulnerability. Setting this to VersionKind.MAXIMUM means no such version is yet available.
  final pulumi.Input<Version?>? fixedVersion,

  /// Whether this detail is obsolete. Occurrences are expected not to point to obsolete details.
  final pulumi.Input<bool?>? isObsolete,

  /// The type of package; whether native or non native (e.g., ruby gems, node.js packages, etc.).
  final pulumi.Input<String?>? packageType,

  /// The distro assigned severity of this vulnerability.
  final pulumi.Input<String?>? severityName,

  /// The source from which the information in this Detail was obtained.
  final pulumi.Input<String?>? source,

  /// The time this information was last changed at the source. This is an upstream timestamp from the underlying information source - e.g. Ubuntu security tracker.
  final pulumi.Input<String?>? sourceUpdateTime,

  /// The name of the vendor of the product.
  final pulumi.Input<String?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedCpeUri': affectedCpeUri,
      'affectedPackage': affectedPackage,
      'affectedVersionEnd':
          ?pulumi.Input.mapOptionalInputValue<Version, Map<String, dynamic>>(
            affectedVersionEnd,
            (value) => value.toMap(),
          ),
      'affectedVersionStart':
          ?pulumi.Input.mapOptionalInputValue<Version, Map<String, dynamic>>(
            affectedVersionStart,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'fixedCpeUri': ?fixedCpeUri,
      'fixedPackage': ?fixedPackage,
      'fixedVersion':
          ?pulumi.Input.mapOptionalInputValue<Version, Map<String, dynamic>>(
            fixedVersion,
            (value) => value.toMap(),
          ),
      'isObsolete': ?isObsolete,
      'packageType': ?packageType,
      'severityName': ?severityName,
      'source': ?source,
      'sourceUpdateTime': ?sourceUpdateTime,
      'vendor': ?vendor,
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
      affectedVersionEnd: pulumi.decodeOptionalObjectInput(
        map['affectedVersionEnd'],
        Version.fromMap,
      ),
      affectedVersionStart: pulumi.decodeOptionalObjectInput(
        map['affectedVersionStart'],
        Version.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fixedCpeUri: pulumi.decodeOptionalInput(
        map['fixedCpeUri'],
        pulumi.decodeString,
      ),
      fixedPackage: pulumi.decodeOptionalInput(
        map['fixedPackage'],
        pulumi.decodeString,
      ),
      fixedVersion: pulumi.decodeOptionalObjectInput(
        map['fixedVersion'],
        Version.fromMap,
      ),
      isObsolete: pulumi.decodeOptionalInput(
        map['isObsolete'],
        pulumi.decodeBool,
      ),
      packageType: pulumi.decodeOptionalInput(
        map['packageType'],
        pulumi.decodeString,
      ),
      severityName: pulumi.decodeOptionalInput(
        map['severityName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceUpdateTime: pulumi.decodeOptionalInput(
        map['sourceUpdateTime'],
        pulumi.decodeString,
      ),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
    );
  }
}
