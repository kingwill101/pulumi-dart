// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vulnerability_location_response.dart';

/// This message wraps a location affected by a vulnerability and its associated fix (if one is available).
class const PackageIssueResponseContaineranalysisV1alpha1({
  /// The location of the vulnerability.
  required final pulumi.Input<VulnerabilityLocationResponse> affectedLocation,

  /// The distro or language system assigned severity for this vulnerability when that is available and note provider assigned severity when distro or language system has not yet assigned a severity for this vulnerability.
  required final pulumi.Input<String> effectiveSeverity,

  /// The location of the available fix for vulnerability.
  required final pulumi.Input<VulnerabilityLocationResponse> fixedLocation,

  /// The type of package (e.g. OS, MAVEN, GO).
  required final pulumi.Input<String> packageType,
  required final pulumi.Input<String> severityName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affectedLocation':
          pulumi.Input.mapInputValue<
            VulnerabilityLocationResponse,
            Map<String, dynamic>
          >(affectedLocation, (value) => value.toMap()),
      'effectiveSeverity': effectiveSeverity,
      'fixedLocation':
          pulumi.Input.mapInputValue<
            VulnerabilityLocationResponse,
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
        VulnerabilityLocationResponse.fromMap,
      ),
      effectiveSeverity: pulumi.decodeInput(
        map['effectiveSeverity'],
        pulumi.decodeString,
      ),
      fixedLocation: pulumi.decodeObjectInput(
        map['fixedLocation'],
        VulnerabilityLocationResponse.fromMap,
      ),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      severityName: pulumi.decodeInput(
        map['severityName'],
        pulumi.decodeString,
      ),
    );
  }
}
