// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_requested_options_response.dart';
import 'google_privacy_dlp_v2_result_response.dart';

/// The results of an inspect DataSource job.
class const GooglePrivacyDlpV2InspectDataSourceDetailsResponse({
  /// The configuration used for this job.
  required final pulumi.Input<GooglePrivacyDlpV2RequestedOptionsResponse>
  requestedOptions,

  /// A summary of the outcome of this inspection job.
  required final pulumi.Input<GooglePrivacyDlpV2ResultResponse> result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestedOptions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RequestedOptionsResponse,
            Map<String, dynamic>
          >(requestedOptions, (value) => value.toMap()),
      'result':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ResultResponse,
            Map<String, dynamic>
          >(result, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestedOptions: pulumi.decodeObjectInput(
        map['requestedOptions'],
        GooglePrivacyDlpV2RequestedOptionsResponse.fromMap,
      ),
      result: pulumi.decodeObjectInput(
        map['result'],
        GooglePrivacyDlpV2ResultResponse.fromMap,
      ),
    );
  }
}
