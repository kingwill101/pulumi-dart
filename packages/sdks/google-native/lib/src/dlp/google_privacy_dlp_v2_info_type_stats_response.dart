// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_info_type_response.dart';

/// Statistics regarding a specific InfoType.
class const GooglePrivacyDlpV2InfoTypeStatsResponse({
  /// Number of findings for this infoType.
  required final pulumi.Input<String> count,

  /// The type of finding this stat is for.
  required final pulumi.Input<GooglePrivacyDlpV2InfoTypeResponse> infoType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'infoType':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InfoTypeResponse,
            Map<String, dynamic>
          >(infoType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      infoType: pulumi.decodeObjectInput(
        map['infoType'],
        GooglePrivacyDlpV2InfoTypeResponse.fromMap,
      ),
    );
  }
}
