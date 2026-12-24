// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'byte_match_set_byte_match_tuple.dart';

/// {@template pulumi_waf_byte_match_set_byte_match_set_args_doc}
/// The set of arguments for ByteMatchSet.
/// {@endtemplate}
/// {@macro pulumi_waf_byte_match_set_byte_match_set_args_doc}
class const ByteMatchSetArgs({
  /// Settings for the bytes (typically a string that corresponds with ASCII characters) to search for in web requests, the location in requests to search, and other settings. See `byteMatchTuples` Block below for details.
  final pulumi.Input<List<ByteMatchSetByteMatchTuple>?>? byteMatchTuples,

  /// Name or description of the Byte Match Set.
  final pulumi.Input<String?>? name,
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
    );
  }
}
