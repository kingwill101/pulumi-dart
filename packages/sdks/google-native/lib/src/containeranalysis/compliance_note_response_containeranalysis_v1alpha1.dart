// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cis_benchmark_response_containeranalysis_v1alpha1.dart';
import 'compliance_version_response_containeranalysis_v1alpha1.dart';

/// ComplianceNote encapsulates all information about a specific compliance check.
class const ComplianceNoteResponseContaineranalysisV1alpha1({
  /// Right now we only have one compliance type, but we may add additional types in the future.
  required final pulumi.Input<CisBenchmarkResponseContaineranalysisV1alpha1>
  cisBenchmark,

  /// A description about this compliance check.
  required final pulumi.Input<String> description,

  /// A rationale for the existence of this compliance check.
  required final pulumi.Input<String> rationale,

  /// A description of remediation steps if the compliance check fails.
  required final pulumi.Input<String> remediation,

  /// Serialized scan instructions with a predefined format.
  required final pulumi.Input<String> scanInstructions,

  /// The title that identifies this compliance check.
  required final pulumi.Input<String> title,

  /// The OS and config versions the benchmark applies to.
  required final pulumi.Input<
    List<ComplianceVersionResponseContaineranalysisV1alpha1>
  >
  version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cisBenchmark':
          pulumi.Input.mapInputValue<
            CisBenchmarkResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(cisBenchmark, (value) => value.toMap()),
      'description': description,
      'rationale': rationale,
      'remediation': remediation,
      'scanInstructions': scanInstructions,
      'title': title,
      'version':
          pulumi.Input.mapInputValue<
            List<ComplianceVersionResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            version,
            (value) =>
                pulumi.Input.encodeList<
                  ComplianceVersionResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cisBenchmark: pulumi.decodeObjectInput(
        map['cisBenchmark'],
        CisBenchmarkResponseContaineranalysisV1alpha1.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      rationale: pulumi.decodeInput(map['rationale'], pulumi.decodeString),
      remediation: pulumi.decodeInput(map['remediation'], pulumi.decodeString),
      scanInstructions: pulumi.decodeInput(
        map['scanInstructions'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      version: pulumi.decodeInput(
        map['version'],
        (value) => pulumi.decodeObjectList(
          value,
          ComplianceVersionResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
    );
  }
}
