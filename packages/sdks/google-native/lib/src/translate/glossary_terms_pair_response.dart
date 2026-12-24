// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_term_response.dart';

/// Represents a single entry for an unidirectional glossary.
class const GlossaryTermsPairResponse({
  /// The source term is the term that will get match in the text,
  required final pulumi.Input<GlossaryTermResponse> sourceTerm,

  /// The term that will replace the match source term.
  required final pulumi.Input<GlossaryTermResponse> targetTerm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceTerm':
          pulumi.Input.mapInputValue<
            GlossaryTermResponse,
            Map<String, dynamic>
          >(sourceTerm, (value) => value.toMap()),
      'targetTerm':
          pulumi.Input.mapInputValue<
            GlossaryTermResponse,
            Map<String, dynamic>
          >(targetTerm, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceTerm: pulumi.decodeObjectInput(
        map['sourceTerm'],
        GlossaryTermResponse.fromMap,
      ),
      targetTerm: pulumi.decodeObjectInput(
        map['targetTerm'],
        GlossaryTermResponse.fromMap,
      ),
    );
  }
}
