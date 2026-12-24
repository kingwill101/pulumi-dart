// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'xss_match_set_xss_match_tuple.dart';

/// {@template pulumi_wafregional_xss_match_set_xss_match_set_args_doc}
/// The set of arguments for XssMatchSet.
/// {@endtemplate}
/// {@macro pulumi_wafregional_xss_match_set_xss_match_set_args_doc}
class const XssMatchSetArgs({
  /// Name of the set.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Parts of web requests that you want to inspect for cross-site scripting attacks. See `xssMatchTuple` Block below for details.
  final pulumi.Input<List<XssMatchSetXssMatchTuple>?>? xssMatchTuples,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      xssMatchTuples: pulumi.decodeOptionalInput(
        map['xssMatchTuples'],
        (value) =>
            pulumi.decodeObjectList(value, XssMatchSetXssMatchTuple.fromMap),
      ),
    );
  }
}
