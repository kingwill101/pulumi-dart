// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_id_response.dart';

/// A quasi-identifier column has a custom_tag, used to know which column in the data corresponds to which column in the statistical model.
class const GooglePrivacyDlpV2QuasiIdentifierFieldResponse({
  /// A column can be tagged with a custom tag. In this case, the user must indicate an auxiliary table that contains statistical information on the possible values of this column (below).
  required final pulumi.Input<String> customTag,

  /// Identifies the column.
  required final pulumi.Input<GooglePrivacyDlpV2FieldIdResponse> field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customTag': customTag,
      'field':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FieldIdResponse,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customTag: pulumi.decodeInput(map['customTag'], pulumi.decodeString),
      field: pulumi.decodeObjectInput(
        map['field'],
        GooglePrivacyDlpV2FieldIdResponse.fromMap,
      ),
    );
  }
}
