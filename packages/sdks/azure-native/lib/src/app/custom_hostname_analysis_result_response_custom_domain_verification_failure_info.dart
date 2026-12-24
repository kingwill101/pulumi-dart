// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_hostname_analysis_result_response_details.dart';

/// Raw failure information if DNS verification fails.
class const CustomHostnameAnalysisResultResponseCustomDomainVerificationFailureInfo({
  /// Standardized string to programmatically identify the error.
  required final pulumi.Input<String> code,

  /// Details or the error
  final pulumi.Input<List<CustomHostnameAnalysisResultResponseDetails>?>?
  details,

  /// Detailed error description and debugging information.
  required final pulumi.Input<String> message,

  /// Detailed error description and debugging information.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomHostnameAnalysisResultResponseDetails>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  CustomHostnameAnalysisResultResponseDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomHostnameAnalysisResultResponseDetails.fromMap,
        ),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
