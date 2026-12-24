// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'byte_match_set_byte_match_tuple.dart';

/// {@template pulumi_wafregional_byte_match_set_byte_match_set_args_doc}
/// The set of arguments for ByteMatchSet.
/// {@endtemplate}
/// {@macro pulumi_wafregional_byte_match_set_byte_match_set_args_doc}
class const ByteMatchSetArgs({
  /// Settings for the ByteMatchSet, such as the bytes (typically a string that corresponds with ASCII characters) that you want AWS WAF to search for in web requests. See `byteMatchTuples` Block below for details.
  final pulumi.Input<List<ByteMatchSetByteMatchTuple>?>? byteMatchTuples,

  /// Name or description of the ByteMatchSet.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byteMatchTuples':
          ?pulumi.Input.mapOptionalInputValue<
            List<ByteMatchSetByteMatchTuple>,
            List<Map<String, dynamic>>
          >(
            byteMatchTuples,
            (value) =>
                pulumi.Input.encodeList<
                  ByteMatchSetByteMatchTuple,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byteMatchTuples: pulumi.decodeOptionalInput(
        map['byteMatchTuples'],
        (value) =>
            pulumi.decodeObjectList(value, ByteMatchSetByteMatchTuple.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
