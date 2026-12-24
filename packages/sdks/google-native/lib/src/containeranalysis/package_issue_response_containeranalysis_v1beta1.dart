// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vulnerability_location_response_containeranalysis_v1beta1.dart';

/// This message wraps a location affected by a vulnerability and its associated fix (if one is available).
class const PackageIssueResponseContaineranalysisV1beta1({
  /// The location of the vulnerability.
  required final pulumi.Input<
    VulnerabilityLocationResponseContaineranalysisV1beta1
  >
  affectedLocation,

  /// The distro or language system assigned severity for this vulnerability when that is available and note provider assigned severity when it is not available.
  required final pulumi.Input<String> effectiveSeverity,

  /// The location of the available fix for vulnerability.
  required final pulumi.Input<
    VulnerabilityLocationResponseContaineranalysisV1beta1
  >
  fixedLocation,

  /// The type of package (e.g. OS, MAVEN, GO).
  required final pulumi.Input<String> packageType,

  /// Deprecated, use Details.effective_severity instead The severity (e.g., distro assigned severity) for this vulnerability.
  required final pulumi.Input<String> severityName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedLocation':
          pulumi.Input.mapInputValue<
            VulnerabilityLocationResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(affectedLocation, (value) => value.toMap()),
      'effectiveSeverity': effectiveSeverity,
      'fixedLocation':
          pulumi.Input.mapInputValue<
            VulnerabilityLocationResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(fixedLocation, (value) => value.toMap()),
      'packageType': packageType,
      'severityName': severityName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affectedLocation: pulumi.decodeObjectInput(
        map['affectedLocation'],
        VulnerabilityLocationResponseContaineranalysisV1beta1.fromMap,
      ),
      effectiveSeverity: pulumi.decodeInput(
        map['effectiveSeverity'],
        pulumi.decodeString,
      ),
      fixedLocation: pulumi.decodeObjectInput(
        map['fixedLocation'],
        VulnerabilityLocationResponseContaineranalysisV1beta1.fromMap,
      ),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      severityName: pulumi.decodeInput(
        map['severityName'],
        pulumi.decodeString,
      ),
    );
  }
}
