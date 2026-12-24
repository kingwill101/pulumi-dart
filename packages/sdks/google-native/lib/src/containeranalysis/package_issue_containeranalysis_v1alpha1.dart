// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vulnerability_location.dart';

/// This message wraps a location affected by a vulnerability and its associated fix (if one is available).
class const PackageIssueContaineranalysisV1alpha1({
  /// The location of the vulnerability.
  final pulumi.Input<VulnerabilityLocation?>? affectedLocation,

  /// The location of the available fix for vulnerability.
  final pulumi.Input<VulnerabilityLocation?>? fixedLocation,

  /// The type of package (e.g. OS, MAVEN, GO).
  final pulumi.Input<String?>? packageType,
  final pulumi.Input<String?>? severityName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityLocation,
            Map<String, dynamic>
          >(affectedLocation, (value) => value.toMap()),
      'fixedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityLocation,
            Map<String, dynamic>
          >(fixedLocation, (value) => value.toMap()),
      'packageType': ?packageType,
      'severityName': ?severityName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affectedLocation: pulumi.decodeOptionalObjectInput(
        map['affectedLocation'],
        VulnerabilityLocation.fromMap,
      ),
      fixedLocation: pulumi.decodeOptionalObjectInput(
        map['fixedLocation'],
        VulnerabilityLocation.fromMap,
      ),
      packageType: pulumi.decodeOptionalInput(
        map['packageType'],
        pulumi.decodeString,
      ),
      severityName: pulumi.decodeOptionalInput(
        map['severityName'],
        pulumi.decodeString,
      ),
    );
  }
}
