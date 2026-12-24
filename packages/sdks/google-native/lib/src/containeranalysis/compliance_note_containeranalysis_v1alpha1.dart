// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cis_benchmark_containeranalysis_v1alpha1.dart';
import 'compliance_version_containeranalysis_v1alpha1.dart';

/// ComplianceNote encapsulates all information about a specific compliance check.
class const ComplianceNoteContaineranalysisV1alpha1({
  /// Right now we only have one compliance type, but we may add additional types in the future.
  final pulumi.Input<CisBenchmarkContaineranalysisV1alpha1?>? cisBenchmark,

  /// A description about this compliance check.
  final pulumi.Input<String?>? description,

  /// A rationale for the existence of this compliance check.
  final pulumi.Input<String?>? rationale,

  /// A description of remediation steps if the compliance check fails.
  final pulumi.Input<String?>? remediation,

  /// Serialized scan instructions with a predefined format.
  final pulumi.Input<String?>? scanInstructions,

  /// The title that identifies this compliance check.
  final pulumi.Input<String?>? title,

  /// The OS and config versions the benchmark applies to.
  final pulumi.Input<List<ComplianceVersionContaineranalysisV1alpha1>?>?
  version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cisBenchmark':
          ?pulumi.Input.mapOptionalInputValue<
            CisBenchmarkContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(cisBenchmark, (value) => value.toMap()),
      'description': ?description,
      'rationale': ?rationale,
      'remediation': ?remediation,
      'scanInstructions': ?scanInstructions,
      'title': ?title,
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComplianceVersionContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            version,
            (value) =>
                pulumi.Input.encodeList<
                  ComplianceVersionContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cisBenchmark: pulumi.decodeOptionalObjectInput(
        map['cisBenchmark'],
        CisBenchmarkContaineranalysisV1alpha1.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      rationale: pulumi.decodeOptionalInput(
        map['rationale'],
        pulumi.decodeString,
      ),
      remediation: pulumi.decodeOptionalInput(
        map['remediation'],
        pulumi.decodeString,
      ),
      scanInstructions: pulumi.decodeOptionalInput(
        map['scanInstructions'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(
        map['version'],
        (value) => pulumi.decodeObjectList(
          value,
          ComplianceVersionContaineranalysisV1alpha1.fromMap,
        ),
      ),
    );
  }
}
