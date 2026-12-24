// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the locations for fetching the provenance attestations.
class const AttestationSourceResponse({
  /// The IDs of the GCP projects storing the SLSA attestations as Container Analysis Occurrences.
  required final pulumi.Input<List<String>>
  containerAnalysisAttestationProjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAnalysisAttestationProjects':
          containerAnalysisAttestationProjects,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAnalysisAttestationProjects: pulumi.decodeInput(
        map['containerAnalysisAttestationProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
