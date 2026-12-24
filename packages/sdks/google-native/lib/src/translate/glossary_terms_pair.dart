// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_term.dart';

/// Represents a single entry for an unidirectional glossary.
class const GlossaryTermsPair({
  /// The source term is the term that will get match in the text,
  final pulumi.Input<GlossaryTerm?>? sourceTerm,

  /// The term that will replace the match source term.
  final pulumi.Input<GlossaryTerm?>? targetTerm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceTerm':
          ?pulumi.Input.mapOptionalInputValue<
            GlossaryTerm,
            Map<String, dynamic>
          >(sourceTerm, (value) => value.toMap()),
      'targetTerm':
          ?pulumi.Input.mapOptionalInputValue<
            GlossaryTerm,
            Map<String, dynamic>
          >(targetTerm, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceTerm: pulumi.decodeOptionalObjectInput(
        map['sourceTerm'],
        GlossaryTerm.fromMap,
      ),
      targetTerm: pulumi.decodeOptionalObjectInput(
        map['targetTerm'],
        GlossaryTerm.fromMap,
      ),
    );
  }
}
