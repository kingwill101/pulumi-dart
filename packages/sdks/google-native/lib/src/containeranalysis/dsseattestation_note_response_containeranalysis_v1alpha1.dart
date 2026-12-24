// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dssehint_response_containeranalysis_v1alpha1.dart';

/// A note describing an attestation
class const DSSEAttestationNoteResponseContaineranalysisV1alpha1({
  /// DSSEHint hints at the purpose of the attestation authority.
  required final pulumi.Input<DSSEHintResponseContaineranalysisV1alpha1> hint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hint':
          pulumi.Input.mapInputValue<
            DSSEHintResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(hint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hint: pulumi.decodeObjectInput(
        map['hint'],
        DSSEHintResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
