// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_regexes_response.dart';

/// Specifies a collection of BigQuery tables. Used for Discovery.
class const GooglePrivacyDlpV2BigQueryTableCollectionResponse({
  /// A collection of regular expressions to match a BigQuery table against.
  required final pulumi.Input<GooglePrivacyDlpV2BigQueryRegexesResponse>
  includeRegexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeRegexes':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2BigQueryRegexesResponse,
            Map<String, dynamic>
          >(includeRegexes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeRegexes: pulumi.decodeObjectInput(
        map['includeRegexes'],
        GooglePrivacyDlpV2BigQueryRegexesResponse.fromMap,
      ),
    );
  }
}
