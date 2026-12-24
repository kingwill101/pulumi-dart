// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1_slsa_provenance_zero_two_slsa_completeness.dart';

/// Other properties of the build.
class const GrafeasV1SlsaProvenanceZeroTwoSlsaMetadata({
  final pulumi.Input<String?>? buildFinishedOn,
  final pulumi.Input<String?>? buildInvocationId,
  final pulumi.Input<String?>? buildStartedOn,
  final pulumi.Input<GrafeasV1SlsaProvenanceZeroTwoSlsaCompleteness?>?
  completeness,
  final pulumi.Input<bool?>? reproducible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildFinishedOn': ?buildFinishedOn,
      'buildInvocationId': ?buildInvocationId,
      'buildStartedOn': ?buildStartedOn,
      'completeness':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaCompleteness,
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
        GrafeasV1SlsaProvenanceZeroTwoSlsaCompleteness.fromMap,
      ),
      reproducible: pulumi.decodeOptionalInput(
        map['reproducible'],
        pulumi.decodeBool,
      ),
    );
  }
}
