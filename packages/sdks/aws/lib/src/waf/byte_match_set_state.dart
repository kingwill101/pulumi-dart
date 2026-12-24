// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'byte_match_set_byte_match_tuple.dart';

/// Input properties used for looking up and filtering ByteMatchSet resources.
class const ByteMatchSetState({
  /// ARN of the Byte Match Set.
  final pulumi.Input<String?>? arn,

  /// Settings for the bytes (typically a string that corresponds with ASCII characters) to search for in web requests, the location in requests to search, and other settings. See `byteMatchTuples` Block below for details.
  final pulumi.Input<List<ByteMatchSetByteMatchTuple>?>? byteMatchTuples,

  /// Name or description of the Byte Match Set.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      byteMatchTuples: pulumi.decodeOptionalInput(
        map['byteMatchTuples'],
        (value) =>
            pulumi.decodeObjectList(value, ByteMatchSetByteMatchTuple.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
