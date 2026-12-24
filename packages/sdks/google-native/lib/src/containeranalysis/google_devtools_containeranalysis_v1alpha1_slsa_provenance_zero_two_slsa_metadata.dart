// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_completeness.dart';

/// Other properties of the build.
class const GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMetadata({
  /// The timestamp of when the build completed.
  final pulumi.Input<String?>? buildFinishedOn,

  /// Identifies this particular build invocation, which can be useful for finding associated logs or other ad-hoc analysis.
  final pulumi.Input<String?>? buildInvocationId,

  /// The timestamp of when the build started.
  final pulumi.Input<String?>? buildStartedOn,

  /// Indicates that the builder claims certain fields in this message to be complete.
  final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaCompleteness?
  >?
  completeness,

  /// If true, the builder claims that running invocation on materials will produce bit-for-bit identical output.
  final pulumi.Input<bool?>? reproducible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildFinishedOn': ?buildFinishedOn,
      'buildInvocationId': ?buildInvocationId,
      'buildStartedOn': ?buildStartedOn,
      'completeness':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaCompleteness,
            Map<String, dynamic>
          >(completeness, (value) => value.toMap()),
      'reproducible': ?reproducible,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildFinishedOn: pulumi.decodeOptionalInput(
        map['buildFinishedOn'],
        pulumi.decodeString,
      ),
      buildInvocationId: pulumi.decodeOptionalInput(
        map['buildInvocationId'],
        pulumi.decodeString,
      ),
      buildStartedOn: pulumi.decodeOptionalInput(
        map['buildStartedOn'],
        pulumi.decodeString,
      ),
      completeness: pulumi.decodeOptionalObjectInput(
        map['completeness'],
        GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaCompleteness
            .fromMap,
      ),
      reproducible: pulumi.decodeOptionalInput(
        map['reproducible'],
        pulumi.decodeBool,
      ),
    );
  }
}
