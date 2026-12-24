// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parser_extension_dynamic_parsing_opted_field.dart';

class const ParserExtensionDynamicParsing({
  /// List of fields to be parsed.
  /// Structure is documented below.
  final pulumi.Input<List<ParserExtensionDynamicParsingOptedField>?>?
  optedFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParserExtensionDynamicParsingOptedField>,
            List<Map<String, dynamic>>
          >(
            optedFields,
            (value) =>
                pulumi.Input.encodeList<
                  ParserExtensionDynamicParsingOptedField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optedFields: pulumi.decodeOptionalInput(
        map['optedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          ParserExtensionDynamicParsingOptedField.fromMap,
        ),
      ),
    );
  }
}
