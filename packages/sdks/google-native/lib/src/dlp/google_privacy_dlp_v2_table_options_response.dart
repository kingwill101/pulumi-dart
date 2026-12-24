// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_id_response.dart';

/// Instructions regarding the table content being inspected.
class const GooglePrivacyDlpV2TableOptionsResponse({
  /// The columns that are the primary keys for table objects included in ContentItem. A copy of this cell's value will stored alongside alongside each finding so that the finding can be traced to the specific row it came from. No more than 3 may be provided.
  required final pulumi.Input<List<GooglePrivacyDlpV2FieldIdResponse>>
  identifyingFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifyingFields':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2FieldIdResponse>,
            List<Map<String, dynamic>>
          >(
            identifyingFields,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifyingFields: pulumi.decodeInput(
        map['identifyingFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2FieldIdResponse.fromMap,
        ),
      ),
    );
  }
}
