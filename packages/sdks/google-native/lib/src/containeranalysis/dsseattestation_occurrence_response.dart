// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'envelope_response.dart';
import 'in_toto_statement_response.dart';

/// Deprecated. Prefer to use a regular Occurrence, and populate the Envelope at the top level of the Occurrence.
class const DSSEAttestationOccurrenceResponse({
  /// If doing something security critical, make sure to verify the signatures in this metadata.
  required final pulumi.Input<EnvelopeResponse> envelope,
  required final pulumi.Input<InTotoStatementResponse> statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envelope':
          pulumi.Input.mapInputValue<EnvelopeResponse, Map<String, dynamic>>(
            envelope,
            (value) => value.toMap(),
          ),
      'statement':
          pulumi.Input.mapInputValue<
            InTotoStatementResponse,
            Map<String, dynamic>
          >(statement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envelope: pulumi.decodeObjectInput(
        map['envelope'],
        EnvelopeResponse.fromMap,
      ),
      statement: pulumi.decodeObjectInput(
        map['statement'],
        InTotoStatementResponse.fromMap,
      ),
    );
  }
}
