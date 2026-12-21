// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'xss_match_set_xss_match_tuple.dart';

/// {@template pulumi_waf_xss_match_set_xss_match_set_args_doc}
/// The set of arguments for XssMatchSet.
/// {@endtemplate}
/// {@macro pulumi_waf_xss_match_set_xss_match_set_args_doc}
class XssMatchSetArgs {
  /// Name or description of the XssMatchSet.
  final pulumi.Input<String?>? name;
  /// Parts of web requests to inspect for cross-site scripting attacks. See `xssMatchTuples` Block below for details.
  final pulumi.Input<List<XssMatchSetXssMatchTuple>?>? xssMatchTuples;

  /// Creates a new [XssMatchSetArgs].
  /// [name] Name or description of the XssMatchSet.
  /// [xssMatchTuples] Parts of web requests to inspect for cross-site scripting attacks. See `xssMatchTuples` Block below for details.
  const XssMatchSetArgs({
    this.name,
    this.xssMatchTuples,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'xssMatchTuples': ?pulumi.Input.mapOptionalInputValue<List<XssMatchSetXssMatchTuple>, List<Map<String, dynamic>>>(xssMatchTuples, (value) => pulumi.Input.encodeList<XssMatchSetXssMatchTuple, Map<String, dynamic>>(value, (value) => value.toMap())),
    };
  }

  factory XssMatchSetArgs.fromMap(Map<String, dynamic> map) {
    return XssMatchSetArgs(
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      xssMatchTuples: (() { final guardedValue = map['xssMatchTuples']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<XssMatchSetXssMatchTuple>(guardedValue, (value) => XssMatchSetXssMatchTuple.fromMap((value as Map).cast<String, dynamic>()))); })(),
    );
  }
}
