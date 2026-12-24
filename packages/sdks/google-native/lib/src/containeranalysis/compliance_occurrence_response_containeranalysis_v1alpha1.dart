// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'non_compliant_file_response_containeranalysis_v1alpha1.dart';

/// An indication that the compliance checks in the associated ComplianceNote were not satisfied for particular resources or a specified reason.
class const ComplianceOccurrenceResponseContaineranalysisV1alpha1({
  /// The reason for non compliance of these files.
  required final pulumi.Input<String> nonComplianceReason,

  /// A list of files which are violating compliance checks.
  required final pulumi.Input<
    List<NonCompliantFileResponseContaineranalysisV1alpha1>
  >
  nonCompliantFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonComplianceReason': nonComplianceReason,
      'nonCompliantFiles':
          pulumi.Input.mapInputValue<
            List<NonCompliantFileResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            nonCompliantFiles,
            (value) =>
                pulumi.Input.encodeList<
                  NonCompliantFileResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonComplianceReason: pulumi.decodeInput(
        map['nonComplianceReason'],
        pulumi.decodeString,
      ),
      nonCompliantFiles: pulumi.decodeInput(
        map['nonCompliantFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          NonCompliantFileResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
    );
  }
}
