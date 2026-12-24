// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dssehint_containeranalysis_v1alpha1.dart';

/// A note describing an attestation
class const DSSEAttestationNoteContaineranalysisV1alpha1({
  /// DSSEHint hints at the purpose of the attestation authority.
  final pulumi.Input<DSSEHintContaineranalysisV1alpha1?>? hint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hint':
          ?pulumi.Input.mapOptionalInputValue<
            DSSEHintContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(hint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hint: pulumi.decodeOptionalObjectInput(
        map['hint'],
        DSSEHintContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
