// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vulnerability_location_containeranalysis_v1beta1.dart';

/// This message wraps a location affected by a vulnerability and its associated fix (if one is available).
class const PackageIssueContaineranalysisV1beta1({
  /// The location of the vulnerability.
  required final pulumi.Input<VulnerabilityLocationContaineranalysisV1beta1>
  affectedLocation,

  /// The location of the available fix for vulnerability.
  final pulumi.Input<VulnerabilityLocationContaineranalysisV1beta1?>?
  fixedLocation,

  /// The type of package (e.g. OS, MAVEN, GO).
  final pulumi.Input<String?>? packageType,

  /// Deprecated, use Details.effective_severity instead The severity (e.g., distro assigned severity) for this vulnerability.
  final pulumi.Input<String?>? severityName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedLocation':
          pulumi.Input.mapInputValue<
            VulnerabilityLocationContaineranalysisV1beta1,
            Map<String, dynamic>
          >(affectedLocation, (value) => value.toMap()),
      'fixedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityLocationContaineranalysisV1beta1,
            Map<String, dynamic>
          >(fixedLocation, (value) => value.toMap()),
      'packageType': ?packageType,
      'severityName': ?severityName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affectedLocation: pulumi.decodeObjectInput(
        map['affectedLocation'],
        VulnerabilityLocationContaineranalysisV1beta1.fromMap,
      ),
      fixedLocation: pulumi.decodeOptionalObjectInput(
        map['fixedLocation'],
        VulnerabilityLocationContaineranalysisV1beta1.fromMap,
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
