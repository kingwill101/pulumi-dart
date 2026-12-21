// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'xss_match_set_xss_match_tuple.dart';

/// Input properties used for looking up and filtering XssMatchSet resources.
class XssMatchSetState {
  /// ARN.
  final pulumi.Input<String?>? arn;
  /// Name or description of the XssMatchSet.
  final pulumi.Input<String?>? name;
  /// Parts of web requests to inspect for cross-site scripting attacks. See `xssMatchTuples` Block below for details.
  final pulumi.Input<List<XssMatchSetXssMatchTuple>?>? xssMatchTuples;

  /// Creates a new [XssMatchSetState].
  /// [arn] ARN.
  /// [name] Name or description of the XssMatchSet.
  /// [xssMatchTuples] Parts of web requests to inspect for cross-site scripting attacks. See `xssMatchTuples` Block below for details.
  const XssMatchSetState({
    this.arn,
    this.name,
    this.xssMatchTuples,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'xssMatchTuples': ?pulumi.Input.mapOptionalInputValue<List<XssMatchSetXssMatchTuple>, List<Map<String, dynamic>>>(xssMatchTuples, (value) => pulumi.Input.encodeList<XssMatchSetXssMatchTuple, Map<String, dynamic>>(value, (value) => value.toMap())),
    };
  }

  factory XssMatchSetState.fromMap(Map<String, dynamic> map) {
    return XssMatchSetState(
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      xssMatchTuples: (() { final guardedValue = map['xssMatchTuples']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<XssMatchSetXssMatchTuple>(guardedValue, (value) => XssMatchSetXssMatchTuple.fromMap((value as Map).cast<String, dynamic>()))); })(),
    );
  }
}
