// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'verification_result_response.dart';

/// The image validation result.
class const ImageValidationResultsResponse({
  /// The validation results of the image.
  final pulumi.Input<List<VerificationResultResponse>?>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'results':
          ?pulumi.Input.mapOptionalInputValue<
            List<VerificationResultResponse>,
            List<Map<String, dynamic>>
          >(
            results,
            (value) =>
                pulumi.Input.encodeList<
                  VerificationResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      results: pulumi.decodeOptionalInput(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, VerificationResultResponse.fromMap),
      ),
    );
  }
}
