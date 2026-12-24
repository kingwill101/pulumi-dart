// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dssehint_response.dart';

class const DSSEAttestationNoteResponse({
  /// DSSEHint hints at the purpose of the attestation authority.
  required final pulumi.Input<DSSEHintResponse> hint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hint':
          pulumi.Input.mapInputValue<DSSEHintResponse, Map<String, dynamic>>(
            hint,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hint: pulumi.decodeObjectInput(map['hint'], DSSEHintResponse.fromMap),
    );
  }
}
