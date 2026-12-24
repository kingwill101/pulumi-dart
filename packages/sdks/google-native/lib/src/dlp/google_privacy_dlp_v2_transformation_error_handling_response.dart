// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// How to handle transformation errors during de-identification. A transformation error occurs when the requested transformation is incompatible with the data. For example, trying to de-identify an IP address using a `DateShift` transformation would result in a transformation error, since date info cannot be extracted from an IP address. Information about any incompatible transformations, and how they were handled, is returned in the response as part of the `TransformationOverviews`.
class const GooglePrivacyDlpV2TransformationErrorHandlingResponse({
  /// Ignore errors
  required final pulumi.Input<Map<String, dynamic>> leaveUntransformed,

  /// Throw an error
  required final pulumi.Input<Map<String, dynamic>> throwError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'leaveUntransformed': leaveUntransformed,
      'throwError': throwError,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      leaveUntransformed: pulumi.decodeInput(
        map['leaveUntransformed'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      throwError: pulumi.decodeInput(
        map['throwError'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
