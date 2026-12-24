// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'xss_match_set_xss_match_tuple.dart';

/// Input properties used for looking up and filtering XssMatchSet resources.
class const XssMatchSetState({
  /// ARN.
  final pulumi.Input<String?>? arn,

  /// Name or description of the XssMatchSet.
  final pulumi.Input<String?>? name,

  /// Parts of web requests to inspect for cross-site scripting attacks. See `xssMatchTuples` Block below for details.
  final pulumi.Input<List<XssMatchSetXssMatchTuple>?>? xssMatchTuples,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'xssMatchTuples':
          ?pulumi.Input.mapOptionalInputValue<
            List<XssMatchSetXssMatchTuple>,
            List<Map<String, dynamic>>
          >(
            xssMatchTuples,
            (value) =>
                pulumi.Input.encodeList<
                  XssMatchSetXssMatchTuple,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      xssMatchTuples: pulumi.decodeOptionalInput(
        map['xssMatchTuples'],
        (value) =>
            pulumi.decodeObjectList(value, XssMatchSetXssMatchTuple.fromMap),
      ),
    );
  }
}
