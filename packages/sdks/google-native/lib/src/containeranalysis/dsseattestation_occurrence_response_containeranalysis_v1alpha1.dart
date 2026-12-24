// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'envelope_response_containeranalysis_v1alpha1.dart';
import 'in_toto_statement_response_containeranalysis_v1alpha1.dart';

/// An occurrence describing an attestation on a resource
class const DSSEAttestationOccurrenceResponseContaineranalysisV1alpha1({
  /// If doing something security critical, make sure to verify the signatures in this metadata.
  required final pulumi.Input<EnvelopeResponseContaineranalysisV1alpha1>
  envelope,
  required final pulumi.Input<InTotoStatementResponseContaineranalysisV1alpha1>
  statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envelope':
          pulumi.Input.mapInputValue<
            EnvelopeResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(envelope, (value) => value.toMap()),
      'statement':
          pulumi.Input.mapInputValue<
            InTotoStatementResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(statement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envelope: pulumi.decodeObjectInput(
        map['envelope'],
        EnvelopeResponseContaineranalysisV1alpha1.fromMap,
      ),
      statement: pulumi.decodeObjectInput(
        map['statement'],
        InTotoStatementResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
