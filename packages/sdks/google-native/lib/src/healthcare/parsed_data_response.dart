// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'segment_response.dart';

/// The content of a HL7v2 message in a structured format.
class const ParsedDataResponse({
  required final pulumi.Input<List<SegmentResponse>> segments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'segments':
          pulumi.Input.mapInputValue<
            List<SegmentResponse>,
            List<Map<String, dynamic>>
          >(
            segments,
            (value) =>
                pulumi.Input.encodeList<SegmentResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      segments: pulumi.decodeInput(
        map['segments'],
        (value) => pulumi.decodeObjectList(value, SegmentResponse.fromMap),
      ),
    );
  }
}
