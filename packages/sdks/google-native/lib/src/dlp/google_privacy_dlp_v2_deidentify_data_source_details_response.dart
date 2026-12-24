// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_deidentify_data_source_stats_response.dart';
import 'google_privacy_dlp_v2_requested_deidentify_options_response.dart';

/// The results of a Deidentify action from an inspect job.
class const GooglePrivacyDlpV2DeidentifyDataSourceDetailsResponse({
  /// Stats about the de-identification operation.
  required final pulumi.Input<
    GooglePrivacyDlpV2DeidentifyDataSourceStatsResponse
  >
  deidentifyStats,

  /// De-identification config used for the request.
  required final pulumi.Input<
    GooglePrivacyDlpV2RequestedDeidentifyOptionsResponse
  >
  requestedOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deidentifyStats':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeidentifyDataSourceStatsResponse,
            Map<String, dynamic>
          >(deidentifyStats, (value) => value.toMap()),
      'requestedOptions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RequestedDeidentifyOptionsResponse,
            Map<String, dynamic>
          >(requestedOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deidentifyStats: pulumi.decodeObjectInput(
        map['deidentifyStats'],
        GooglePrivacyDlpV2DeidentifyDataSourceStatsResponse.fromMap,
      ),
      requestedOptions: pulumi.decodeObjectInput(
        map['requestedOptions'],
        GooglePrivacyDlpV2RequestedDeidentifyOptionsResponse.fromMap,
      ),
    );
  }
}
