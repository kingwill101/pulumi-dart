// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_deidentify_data_source_details_response.dart';

/// The results of an Action.
class const GooglePrivacyDlpV2ActionDetailsResponse({
  /// Outcome of a de-identification action.
  required final pulumi.Input<
    GooglePrivacyDlpV2DeidentifyDataSourceDetailsResponse
  >
  deidentifyDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deidentifyDetails':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeidentifyDataSourceDetailsResponse,
            Map<String, dynamic>
          >(deidentifyDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deidentifyDetails: pulumi.decodeObjectInput(
        map['deidentifyDetails'],
        GooglePrivacyDlpV2DeidentifyDataSourceDetailsResponse.fromMap,
      ),
    );
  }
}
