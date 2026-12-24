// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'envelope.dart';
import 'in_toto_statement.dart';

/// Deprecated. Prefer to use a regular Occurrence, and populate the Envelope at the top level of the Occurrence.
class const DSSEAttestationOccurrence({
  /// If doing something security critical, make sure to verify the signatures in this metadata.
  final pulumi.Input<Envelope?>? envelope,
  final pulumi.Input<InTotoStatement?>? statement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envelope':
          ?pulumi.Input.mapOptionalInputValue<Envelope, Map<String, dynamic>>(
            envelope,
            (value) => value.toMap(),
          ),
      'statement':
          ?pulumi.Input.mapOptionalInputValue<
            InTotoStatement,
            Map<String, dynamic>
          >(statement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envelope: pulumi.decodeOptionalObjectInput(
        map['envelope'],
        Envelope.fromMap,
      ),
      statement: pulumi.decodeOptionalObjectInput(
        map['statement'],
        InTotoStatement.fromMap,
      ),
    );
  }
}
