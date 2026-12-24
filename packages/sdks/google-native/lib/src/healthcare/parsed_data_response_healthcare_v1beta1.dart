// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'segment_response_healthcare_v1beta1.dart';

/// The content of an HL7v2 message in a structured format.
class const ParsedDataResponseHealthcareV1beta1({
  required final pulumi.Input<List<SegmentResponseHealthcareV1beta1>> segments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'segments':
          pulumi.Input.mapInputValue<
            List<SegmentResponseHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            segments,
            (value) =>
                pulumi.Input.encodeList<
                  SegmentResponseHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      segments: pulumi.decodeInput(
        map['segments'],
        (value) => pulumi.decodeObjectList(
          value,
          SegmentResponseHealthcareV1beta1.fromMap,
        ),
      ),
    );
  }
}
