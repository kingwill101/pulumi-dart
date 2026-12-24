// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_id_response.dart';

/// Compute numerical stats over an individual column, including number of distinct values and value count distribution.
class const GooglePrivacyDlpV2CategoricalStatsConfigResponse({
  /// Field to compute categorical stats on. All column types are supported except for arrays and structs. However, it may be more informative to use NumericalStats when the field type is supported, depending on the data.
  required final pulumi.Input<GooglePrivacyDlpV2FieldIdResponse> field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FieldIdResponse,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeObjectInput(
        map['field'],
        GooglePrivacyDlpV2FieldIdResponse.fromMap,
      ),
    );
  }
}
