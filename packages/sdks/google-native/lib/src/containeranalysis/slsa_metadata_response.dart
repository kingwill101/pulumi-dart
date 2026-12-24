// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slsa_completeness_response.dart';

/// Other properties of the build.
class const SlsaMetadataResponse({
  /// The timestamp of when the build completed.
  required final pulumi.Input<String> buildFinishedOn,

  /// Identifies the particular build invocation, which can be useful for finding associated logs or other ad-hoc analysis. The value SHOULD be globally unique, per in-toto Provenance spec.
  required final pulumi.Input<String> buildInvocationId,

  /// The timestamp of when the build started.
  required final pulumi.Input<String> buildStartedOn,

  /// Indicates that the builder claims certain fields in this message to be complete.
  required final pulumi.Input<SlsaCompletenessResponse> completeness,

  /// If true, the builder claims that running the recipe on materials will produce bit-for-bit identical output.
  required final pulumi.Input<bool> reproducible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildFinishedOn': buildFinishedOn,
      'buildInvocationId': buildInvocationId,
      'buildStartedOn': buildStartedOn,
      'completeness':
          pulumi.Input.mapInputValue<
            SlsaCompletenessResponse,
            Map<String, dynamic>
          >(completeness, (value) => value.toMap()),
      'reproducible': reproducible,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildFinishedOn: pulumi.decodeInput(
        map['buildFinishedOn'],
        pulumi.decodeString,
      ),
      buildInvocationId: pulumi.decodeInput(
        map['buildInvocationId'],
        pulumi.decodeString,
      ),
      buildStartedOn: pulumi.decodeInput(
        map['buildStartedOn'],
        pulumi.decodeString,
      ),
      completeness: pulumi.decodeObjectInput(
        map['completeness'],
        SlsaCompletenessResponse.fromMap,
      ),
      reproducible: pulumi.decodeInput(map['reproducible'], pulumi.decodeBool),
    );
  }
}
