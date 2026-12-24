// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slsa_completeness_containeranalysis_v1alpha1.dart';

/// Other properties of the build.
class const SlsaMetadataContaineranalysisV1alpha1({
  /// The timestamp of when the build completed.
  final pulumi.Input<String?>? buildFinishedOn,

  /// Identifies the particular build invocation, which can be useful for finding associated logs or other ad-hoc analysis. The value SHOULD be globally unique, per in-toto Provenance spec.
  final pulumi.Input<String?>? buildInvocationId,

  /// The timestamp of when the build started.
  final pulumi.Input<String?>? buildStartedOn,

  /// Indicates that the builder claims certain fields in this message to be complete.
  final pulumi.Input<SlsaCompletenessContaineranalysisV1alpha1?>? completeness,

  /// If true, the builder claims that running the recipe on materials will produce bit-for-bit identical output.
  final pulumi.Input<bool?>? reproducible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildFinishedOn': ?buildFinishedOn,
      'buildInvocationId': ?buildInvocationId,
      'buildStartedOn': ?buildStartedOn,
      'completeness':
          ?pulumi.Input.mapOptionalInputValue<
            SlsaCompletenessContaineranalysisV1alpha1,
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
        SlsaCompletenessContaineranalysisV1alpha1.fromMap,
      ),
      reproducible: pulumi.decodeOptionalInput(
        map['reproducible'],
        pulumi.decodeBool,
      ),
    );
  }
}
