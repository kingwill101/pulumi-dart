// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parser_low_code_field_extractors.dart';

class const ParserLowCode({
  /// A representation of a parser extension as a set of field extractors.
  /// Structure is documented below.
  final pulumi.Input<ParserLowCodeFieldExtractors?>? fieldExtractors,

  /// The log used to create this low code parser in the UI.
  final pulumi.Input<String?>? log,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldExtractors':
          ?pulumi.Input.mapOptionalInputValue<
            ParserLowCodeFieldExtractors,
            Map<String, dynamic>
          >(fieldExtractors, (value) => value.toMap()),
      'log': ?log,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldExtractors: pulumi.decodeOptionalObjectInput(
        map['fieldExtractors'],
        ParserLowCodeFieldExtractors.fromMap,
      ),
      log: pulumi.decodeOptionalInput(map['log'], pulumi.decodeString),
    );
  }
}
