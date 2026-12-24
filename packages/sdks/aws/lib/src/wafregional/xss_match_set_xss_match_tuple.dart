// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'xss_match_set_xss_match_tuple_field_to_match.dart';

class const XssMatchSetXssMatchTuple({
  /// Where in a web request to look for cross-site scripting attacks. See `fieldToMatch` Block below for details.
  required final pulumi.Input<XssMatchSetXssMatchTupleFieldToMatch>
  fieldToMatch,

  /// Which text transformation, if any, to perform on the web request before inspecting the request for cross-site scripting attacks.
  required final pulumi.Input<String> textTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          pulumi.Input.mapInputValue<
            XssMatchSetXssMatchTupleFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'textTransformation': textTransformation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeObjectInput(
        map['fieldToMatch'],
        XssMatchSetXssMatchTupleFieldToMatch.fromMap,
      ),
      textTransformation: pulumi.decodeInput(
        map['textTransformation'],
        pulumi.decodeString,
      ),
    );
  }
}
