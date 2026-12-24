// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_expressions_response.dart';

/// A condition for determining whether a transformation should be applied to a field.
class const GooglePrivacyDlpV2RecordConditionResponse({
  /// An expression.
  required final pulumi.Input<GooglePrivacyDlpV2ExpressionsResponse>
  expressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ExpressionsResponse,
            Map<String, dynamic>
          >(expressions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressions: pulumi.decodeObjectInput(
        map['expressions'],
        GooglePrivacyDlpV2ExpressionsResponse.fromMap,
      ),
    );
  }
}
