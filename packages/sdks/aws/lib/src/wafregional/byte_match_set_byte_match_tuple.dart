// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'byte_match_set_byte_match_tuple_field_to_match.dart';

class const ByteMatchSetByteMatchTuple({
  /// Settings for the ByteMatchTuple. See `fieldToMatch` Block below for details.
  required final pulumi.Input<ByteMatchSetByteMatchTupleFieldToMatch>
  fieldToMatch,

  /// Within the portion of a web request that you want to search.
  required final pulumi.Input<String> positionalConstraint,

  /// Value that you want AWS WAF to search for. The maximum length of the value is 50 bytes.
  final pulumi.Input<String?>? targetString,

  /// Formatting way for web request.
  required final pulumi.Input<String> textTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          pulumi.Input.mapInputValue<
            ByteMatchSetByteMatchTupleFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'positionalConstraint': positionalConstraint,
      'targetString': ?targetString,
      'textTransformation': textTransformation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeObjectInput(
        map['fieldToMatch'],
        ByteMatchSetByteMatchTupleFieldToMatch.fromMap,
      ),
      positionalConstraint: pulumi.decodeInput(
        map['positionalConstraint'],
        pulumi.decodeString,
      ),
      targetString: pulumi.decodeOptionalInput(
        map['targetString'],
        pulumi.decodeString,
      ),
      textTransformation: pulumi.decodeInput(
        map['textTransformation'],
        pulumi.decodeString,
      ),
    );
  }
}
