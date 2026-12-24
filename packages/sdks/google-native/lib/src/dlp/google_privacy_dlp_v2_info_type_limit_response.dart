// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_info_type_response.dart';

/// Max findings configuration per infoType, per content item or long running DlpJob.
class const GooglePrivacyDlpV2InfoTypeLimitResponse({
  /// Type of information the findings limit applies to. Only one limit per info_type should be provided. If InfoTypeLimit does not have an info_type, the DLP API applies the limit against all info_types that are found but not specified in another InfoTypeLimit.
  required final pulumi.Input<GooglePrivacyDlpV2InfoTypeResponse> infoType,

  /// Max findings limit for the given infoType.
  required final pulumi.Input<int> maxFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoType':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InfoTypeResponse,
            Map<String, dynamic>
          >(infoType, (value) => value.toMap()),
      'maxFindings': maxFindings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoType: pulumi.decodeObjectInput(
        map['infoType'],
        GooglePrivacyDlpV2InfoTypeResponse.fromMap,
      ),
      maxFindings: pulumi.decodeInput(map['maxFindings'], pulumi.decodeInt),
    );
  }
}
