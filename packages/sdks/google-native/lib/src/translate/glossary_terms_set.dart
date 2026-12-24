// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_term.dart';

/// Represents a single entry for an equivalent term set glossary. This is used for equivalent term sets where each term can be replaced by the other terms in the set.
class const GlossaryTermsSet({
  /// Each term in the set represents a term that can be replaced by the other terms.
  final pulumi.Input<List<GlossaryTerm>?>? terms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'terms':
          ?pulumi.Input.mapOptionalInputValue<
            List<GlossaryTerm>,
            List<Map<String, dynamic>>
          >(
            terms,
            (value) =>
                pulumi.Input.encodeList<GlossaryTerm, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      terms: pulumi.decodeOptionalInput(
        map['terms'],
        (value) => pulumi.decodeObjectList(value, GlossaryTerm.fromMap),
      ),
    );
  }
}
