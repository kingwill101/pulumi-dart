// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failure_detail_response.dart';
import 'inconclusive_detail_response.dart';
import 'skipped_detail_response.dart';
import 'success_detail_response.dart';

/// Interprets a result so that humans and machines can act on it.
class const OutcomeResponse({
  /// More information about a FAILURE outcome. Returns INVALID_ARGUMENT if this field is set but the summary is not FAILURE. Optional
  required final pulumi.Input<FailureDetailResponse> failureDetail,

  /// More information about an INCONCLUSIVE outcome. Returns INVALID_ARGUMENT if this field is set but the summary is not INCONCLUSIVE. Optional
  required final pulumi.Input<InconclusiveDetailResponse> inconclusiveDetail,

  /// More information about a SKIPPED outcome. Returns INVALID_ARGUMENT if this field is set but the summary is not SKIPPED. Optional
  required final pulumi.Input<SkippedDetailResponse> skippedDetail,

  /// More information about a SUCCESS outcome. Returns INVALID_ARGUMENT if this field is set but the summary is not SUCCESS. Optional
  required final pulumi.Input<SuccessDetailResponse> successDetail,

  /// The simplest way to interpret a result. Required
  required final pulumi.Input<String> summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureDetail':
          pulumi.Input.mapInputValue<
            FailureDetailResponse,
            Map<String, dynamic>
          >(failureDetail, (value) => value.toMap()),
      'inconclusiveDetail':
          pulumi.Input.mapInputValue<
            InconclusiveDetailResponse,
            Map<String, dynamic>
          >(inconclusiveDetail, (value) => value.toMap()),
      'skippedDetail':
          pulumi.Input.mapInputValue<
            SkippedDetailResponse,
            Map<String, dynamic>
          >(skippedDetail, (value) => value.toMap()),
      'successDetail':
          pulumi.Input.mapInputValue<
            SuccessDetailResponse,
            Map<String, dynamic>
          >(successDetail, (value) => value.toMap()),
      'summary': summary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureDetail: pulumi.decodeObjectInput(
        map['failureDetail'],
        FailureDetailResponse.fromMap,
      ),
      inconclusiveDetail: pulumi.decodeObjectInput(
        map['inconclusiveDetail'],
        InconclusiveDetailResponse.fromMap,
      ),
      skippedDetail: pulumi.decodeObjectInput(
        map['skippedDetail'],
        SkippedDetailResponse.fromMap,
      ),
      successDetail: pulumi.decodeObjectInput(
        map['successDetail'],
        SuccessDetailResponse.fromMap,
      ),
      summary: pulumi.decodeInput(map['summary'], pulumi.decodeString),
    );
  }
}
